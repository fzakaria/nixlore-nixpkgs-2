From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter 2.0.3 -> 2.2.1
Date: Fri, 04 Jun 2021 08:21:10 +0000
Message-ID: <125488.rc645385304@nixpkgs.nixlore.dev>
In-Reply-To: <125488.rc644846499@nixpkgs.nixlore.dev>
References: <125488@nixpkgs.nixlore.dev> <125488.rc644846499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125488#discussion_r645385304
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -4,18 +4,18 @@ let
> [...]
>    stable = mkFlutter rec {
>      inherit dart version;
>      pname = "flutter";
>      src = fetchurl {
> -      url = "https://storage.googleapis.com/flutter_infra/releases/${channel}/linux/${filename}";
> -      sha256 = "14a63cpkp78rgymmlrppds69jsrdarg33dr43nb7s61r0xfh9icm";
> +      url =
> +        "https://storage.googleapis.com/flutter_infra/releases/${channel}/linux/${filename}";

sure, will fix that. I thought my editor was already using nixpkgs-format actually 😅
