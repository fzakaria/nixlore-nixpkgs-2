From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] mujs: add patch for CVE-2022-44789
Date: Thu, 01 Dec 2022 21:23:08 +0000
Message-ID: <203817.rc1037572480@nixpkgs.nixlore.dev>
In-Reply-To: <203817.rc1036838161@nixpkgs.nixlore.dev>
References: <203817@nixpkgs.nixlore.dev> <203817.rc1036838161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203817#discussion_r1037572480
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/mujs/default.nix b/pkgs/development/interpreters/mujs/default.nix
> @@ -9,6 +9,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-ZpdtHgajUnVKI0Kvc9Guy7U8x82uK2jNoBO33c+SMjM=";
>    };
>  
> +  patches = [

Yup, patch looks quite sensible & self contained and it applies cleanly.
