From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] sqlite: 3.34.0 -> 3.34.1
Date: Fri, 26 Feb 2021 07:32:17 +0000
Message-ID: <110241.rc583435937@nixpkgs.nixlore.dev>
In-Reply-To: <110241.rc583419615@nixpkgs.nixlore.dev>
References: <110241@nixpkgs.nixlore.dev> <110241.rc583419615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110241#discussion_r583435937
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/tools.nix b/pkgs/development/libraries/sqlite/tools.nix
> @@ -4,11 +4,11 @@ let
> [...]
> -    version = "3.34.0";
> +    version = "3.34.1";
>  
>      src = assert version == sqlite.version; fetchurl {
> -      url = "https://sqlite.org/2020/sqlite-src-${archiveVersion version}.zip";
> -      sha256 = "0giklai05shqalj1wwadi9hg5dx6vff8nrblqh9xxljnrq701hm5";
> +      url = "https://sqlite.org/2021/sqlite-src-${archiveVersion version}.zip";
> +      sha256 = "0giklai05shqalj1wwadi9hg5dx6vff8nrblqh9xxljnrq701h00";

🤦 Thanks for catching this, looks like I didn't actually update the checksum.

Fixed in https://github.com/NixOS/nixpkgs/pull/114441
