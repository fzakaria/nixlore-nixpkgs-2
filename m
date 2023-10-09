From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasionally, buildNpmPackage fails to download node_modules
Date: Mon, 09 Oct 2023 15:58:55 +0000
Message-ID: <257805.c1753276463@nixpkgs.nixlore.dev>
In-Reply-To: <257805@nixpkgs.nixlore.dev>
References: <257805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257805#issuecomment-1753276463
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix build github:lilyinstarlight/nixpkgs/fix/prefetch-npm-deps-network-error-recovery#webcord
[1/28/33 built, 34 copied (35.2/35.4 MiB), 49.0 MiB DL] building prefetch-npm-deps-0.1.0 (checkPhase):    Compiling isahc v1.7.2
```
~~Looks like it's stuck~~
Nvm I think my remote connection died, I'll test locally in a few hours
