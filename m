From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overgrowth: init
Date: Tue, 10 May 2022 10:37:06 +0000
Message-ID: <170874.c1122217955@nixpkgs.nixlore.dev>
In-Reply-To: <170874@nixpkgs.nixlore.dev>
References: <170874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170874#issuecomment-1122217955
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed to install for me on linux nixos-unstable amd64:

```
[100%] Built target App_obj2sdf
buildPhase completed in 26 minutes 57 seconds
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
install: missing destination file operand after '/nix/store/mkxx9cdzfvymqdy7a84sn2n13m6vwb3i-overgrowth-unstable-2022-04-29/bin/overgrowth'
Try 'install --help' for more information.
```
