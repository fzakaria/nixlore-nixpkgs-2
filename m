From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add patch for CVE-2021-22945
Date: Tue, 28 Sep 2021 17:05:13 +0000
Message-ID: <139669.rc717780708@nixpkgs.nixlore.dev>
In-Reply-To: <139669.patch.13f8720032ee@nixpkgs.nixlore.dev>
References: <139669@nixpkgs.nixlore.dev> <139669.patch.13f8720032ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139669#discussion_r717780708
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchurl, pkg-config, perl
> +{ stdenv, lib, fetchurl, pkg-config, perl, fetchpatch
>  , http2Support ? true, nghttp2

Stray fetchpatch
