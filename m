From: "woylie" <woylie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_Package_=E2=80=98python-2.7.18.6=E2=80=99_in_cpython?= =?utf-8?q?/2.7/default.nix:341_is_marked_as_insecure,_refusing_to_evaluat?= =?utf-8?q?e.?=
Date: Fri, 09 Jun 2023 04:49:24 +0000
Message-ID: <210098.c1583970930@nixpkgs.nixlore.dev>
In-Reply-To: <210098@nixpkgs.nixlore.dev>
References: <210098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210098#issuecomment-1583970930
X-GitHub-Login: woylie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix run github:utdemir/nix-tree -- /nix/var/nix/profiles/system

I ran that, got into search mode with `/`, typed `python`, and all I see are `python3*` packages. I don't have any references to Python 2 in my `configuration.nix` either. Not sure what to do here, except for `export NIXPKGS_ALLOW_INSECURE=1` whenever I upgrade my system.
