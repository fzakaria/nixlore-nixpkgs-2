From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wrappers: ensure wrapped binaries exist
Date: Fri, 26 Mar 2021 09:21:25 +0000
Message-ID: <117188.c808064296@nixpkgs.nixlore.dev>
In-Reply-To: <117188@nixpkgs.nixlore.dev>
References: <117188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117188#issuecomment-808064296
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we ignore links to files outside the nix store. An example is `libvirt` that needs a wrapper that points to `/run/libvirt/qemu/helpers` which isn't accessible when building in a sandbox.
