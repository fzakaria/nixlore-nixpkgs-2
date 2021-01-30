From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] curl: update CVE patch hashes for extra digits added to index line
Date: Sat, 30 Jan 2021 00:49:58 +0000
Message-ID: <111206.rc567167828@nixpkgs.nixlore.dev>
In-Reply-To: <111206.patch.d237186c2cc1@nixpkgs.nixlore.dev>
References: <111206@nixpkgs.nixlore.dev> <111206.patch.d237186c2cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111206#discussion_r567167828
X-GitHub-Login: erictapen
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

I think we should keep the links to oss-security.
