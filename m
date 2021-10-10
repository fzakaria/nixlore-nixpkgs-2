From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: unstable-2021-08-08 -> unstable-2021-10-09
Date: Sun, 10 Oct 2021 12:02:29 +0000
Message-ID: <141172.c939470100@nixpkgs.nixlore.dev>
In-Reply-To: <141172@nixpkgs.nixlore.dev>
References: <141172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141172#issuecomment-939470100
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the regular updates !
2 superifical questions:
1/ any feature/bugfix that stands out in this update ?
2/ I would like to hack on neovide reusing the nix expression ?
running genericBuild/ buildPhase in a `nix-shell -A neovide <nixpkgs>` ends up with
```
Executing cargoInstallPostBuildHook
cp: cannot stat 'target/x86_64-unknown-linux-gnu/release/*': No such file or directory
```
