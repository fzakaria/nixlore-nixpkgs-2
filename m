From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spidermonkey_91: remove platform restriction
Date: Tue, 31 May 2022 22:53:45 +0000
Message-ID: <172376.c1142712189@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376#issuecomment-1142712189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dropping a note that I'm running into this platform restriction when trying to install `libvirt` on darwin right now as well (that package uses [`platforms.unix`](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/development/libraries/libvirt/default.nix?rgh-link-date=2022-05-31T18%3A37%3A40Z#L247), but fails to build because of spidermonkey.

platforms.unix means it could or did at some point on unix platforms. It does not mean the package could not be broken on darwin throughout time.

Also please follow the contributing guide when naming your commits.
