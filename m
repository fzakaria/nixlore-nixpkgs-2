From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnuradio: various updates
Date: Fri, 22 Oct 2021 11:45:40 +0000
Message-ID: <142557.rc734468811@nixpkgs.nixlore.dev>
In-Reply-To: <142557.rc734463121@nixpkgs.nixlore.dev>
References: <142557@nixpkgs.nixlore.dev> <142557.rc734463121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142557#discussion_r734468811
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
> @@ -41,15 +44,15 @@
>  , pname ? "gnuradio"
>  , versionAttr ? {
>    major = "3.8";
> -  minor = "3";
> -  patch = "1";
> +  minor = "4";
> +  patch = "0";

When I wrote this expression, I noticed `versions.majorMinor` and other functions don't support a version string that has _4_ numbers - "3.9.4.0" - how would it know which 2 numbers are considered the "major" version?
