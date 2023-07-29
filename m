From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.26.1 -> 1.26.3
Date: Sat, 29 Jul 2023 16:20:50 +0000
Message-ID: <246068.rc1278318212@nixpkgs.nixlore.dev>
In-Reply-To: <246068.patch.60d546a96d45@nixpkgs.nixlore.dev>
References: <246068@nixpkgs.nixlore.dev> <246068.patch.60d546a96d45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246068#discussion_r1278318212
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
> @@ -80,8 +80,8 @@ buildBazelPackage rec {
>  
>    fetchAttrs = {
>      sha256 = {
> -      x86_64-linux = "sha256-mw3k2r4heoAcBdcc7uYdnotUBrF1nM5Vmqbay+2DkjI=";
> -      aarch64-linux = "sha256-2gSxzm7SXvrGEgwZnp5KdEpbV/+zdosf8Z5lrkK3QiI=";
> +      x86_64-linux = "sha256-7CB6mRe+q1LMryh50dEjgR+RWU//tbaedgipuB4B+S4=";
> +      aarch64-linux = "";

Ooops, I forgot this. I will update.
