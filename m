From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 3.1.1 -> 3.1.2
Date: Mon, 28 Aug 2023 08:08:09 +0000
Message-ID: <251796.rc1307088379@nixpkgs.nixlore.dev>
In-Reply-To: <251796.rc1306720470@nixpkgs.nixlore.dev>
References: <251796@nixpkgs.nixlore.dev> <251796.rc1306720470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251796#discussion_r1307088379
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -68,12 +62,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> -  meta = {
> +  meta = with lib; {

Done, thanks for the review
