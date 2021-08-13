From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sieve-connect: use installManPage
Date: Fri, 13 Aug 2021 18:53:45 +0000
Message-ID: <133717.rc688718576@nixpkgs.nixlore.dev>
In-Reply-To: <133717.patch.9df172fab0f2@nixpkgs.nixlore.dev>
References: <133717@nixpkgs.nixlore.dev> <133717.patch.9df172fab0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133717#discussion_r688718576
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sieve-connect/default.nix b/pkgs/applications/networking/sieve-connect/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/bin $out/share/man/man1

```suggestion
    mkdir -p $out/bin
```
no need to mkdir it
