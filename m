From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: fix cross
Date: Fri, 14 Apr 2023 03:22:54 +0000
Message-ID: <226081.rc1166240253@nixpkgs.nixlore.dev>
In-Reply-To: <226081.patch.3eb3b323ea35@nixpkgs.nixlore.dev>
References: <226081@nixpkgs.nixlore.dev> <226081.patch.3eb3b323ea35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226081#discussion_r1166240253
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/feh/default.nix b/pkgs/applications/graphics/feh/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper xorg.libXt ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
