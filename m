From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka-comfy: 1.3.0 -> 1.4.0
Date: Tue, 10 Oct 2023 08:06:48 +0000
Message-ID: <259054.rc1351788489@nixpkgs.nixlore.dev>
In-Reply-To: <259054.patch.0e41cfc45105@nixpkgs.nixlore.dev>
References: <259054@nixpkgs.nixlore.dev> <259054.patch.0e41cfc45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259054#discussion_r1351788489
X-GitHub-Login: nagy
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

This line wont work on GitHub.
