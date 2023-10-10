From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka-comfy: 1.3.0 -> 1.4.0
Date: Tue, 10 Oct 2023 08:49:51 +0000
Message-ID: <259054.rc1351903187@nixpkgs.nixlore.dev>
In-Reply-To: <259054.rc1351788489@nixpkgs.nixlore.dev>
References: <259054@nixpkgs.nixlore.dev> <259054.rc1351788489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259054#discussion_r1351903187
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/comfy.nix b/pkgs/data/fonts/iosevka/comfy.nix
> @@ -20,17 +20,17 @@ let
>      "comfy-wide-motion-fixed" # Slab   | Wide    | Monospaced | No        |
>      "comfy-wide-motion-duo"   # Slab   | Wide    | Duospaced  | Yes       |
>    ];
> -  version = "1.3.0";
> -  src = fetchFromSourcehut {
> +  version = "1.4.0";
> +  src = fetchFromGitHub {
>      owner = "~protesilaos";

Nice catch! Surprisingly this works anyway. One can download https://github.com/~protesilaos/iosevka-comfy/archive/1.4.0.tar.gz just fine (removing the `~` also works of course).
