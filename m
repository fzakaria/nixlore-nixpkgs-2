From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] mujs: add patch for CVE-2022-44789
Date: Thu, 01 Dec 2022 08:49:49 +0000
Message-ID: <203817.rc1036838161@nixpkgs.nixlore.dev>
In-Reply-To: <203817.patch.faf60907d8d1@nixpkgs.nixlore.dev>
References: <203817@nixpkgs.nixlore.dev> <203817.patch.faf60907d8d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203817#discussion_r1036838161
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/mujs/default.nix b/pkgs/development/interpreters/mujs/default.nix
> @@ -9,6 +9,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-ZpdtHgajUnVKI0Kvc9Guy7U8x82uK2jNoBO33c+SMjM=";
>    };
>  
> +  patches = [

How do you feel about also backporting https://git.ghostscript.com/?p=mujs.git;a=commit;h=160ae29578054dc09fd91e5401ef040d52797e61 ?

There is no CVE ID attached to it but the commit message is not really reassuring?
