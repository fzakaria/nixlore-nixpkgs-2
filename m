From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Tue, 10 Jan 2023 13:13:13 +0000
Message-ID: <196133.rc1065769451@nixpkgs.nixlore.dev>
In-Reply-To: <196133.rc1045272037@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev> <196133.rc1045272037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#discussion_r1065769451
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

I was not talking about the CI, it seems ok to me at least.
