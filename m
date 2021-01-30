From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] curl: update CVE patch hashes for extra digits added to index line
Date: Sat, 30 Jan 2021 04:52:35 +0000
Message-ID: <111206.rc567197713@nixpkgs.nixlore.dev>
In-Reply-To: <111206.rc567167828@nixpkgs.nixlore.dev>
References: <111206@nixpkgs.nixlore.dev> <111206.rc567167828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111206#discussion_r567197713
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -41,18 +41,8 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      # remove these two patches for cURL >= 7.71.0
> -    (fetchurl {
> -      # https://www.openwall.com/lists/oss-security/2020/06/24/1

Done :+1:
