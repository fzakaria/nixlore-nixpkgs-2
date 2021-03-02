From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: guard desktop file removal
Date: Tue, 02 Mar 2021 09:15:29 +0000
Message-ID: <113189.c788753501@nixpkgs.nixlore.dev>
In-Reply-To: <113189@nixpkgs.nixlore.dev>
References: <113189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113189#issuecomment-788753501
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 you're right as I was on the wrong branch, my patch needs to be in 20.09, not in unstable.
Also the patch reduces to adding `-f` to the [original line](https://github.com/nix-things-mobile/nixpkgs/blob/nixos-20.09/pkgs/applications/virtualization/qemu/default.nix#L155).
