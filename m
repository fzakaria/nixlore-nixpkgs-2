From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Sun, 11 Dec 2022 17:47:19 +0000
Message-ID: <196133.rc1045272037@nixpkgs.nixlore.dev>
In-Reply-To: <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev> <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#discussion_r1045272037
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -31,19 +42,30 @@ in
>      pname = "flutter";
>      version = "3.3.8";
>      dartVersion = "2.18.4";
> -    hash = "sha256-QH+10F6a0XYEvBetiAi45Sfy7WTdVZ1i8VOO4JuSI24=";
> +    flutterHash = {
> +      linux = "sha256-QH+10F6a0XYEvBetiAi45Sfy7WTdVZ1i8VOO4JuSI24=";

Same as here: https://github.com/NixOS/nixpkgs/pull/196133/files#r1013277752
