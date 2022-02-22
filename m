From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: add patches for CVE-2022-0561 & CVE-2022-0562
Date: Tue, 22 Feb 2022 18:20:31 +0000
Message-ID: <161295.rc812233936@nixpkgs.nixlore.dev>
In-Reply-To: <161295.rc811635071@nixpkgs.nixlore.dev>
References: <161295@nixpkgs.nixlore.dev> <161295.rc811635071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161295#discussion_r812233936
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -33,6 +33,16 @@ stdenv.mkDerivation rec {
>        url = "https://gitlab.com/libtiff/libtiff/-/commit/03047a26952a82daaa0792957ce211e0aa51bc64.patch";
>        sha256 = "0cfih55f5qpc84mvlwsffik80bgz6drkflkhrdyqq8m84jw3mbwb";
>      })
> +    (fetchpatch {
> +      name = "CVE-2022-0561.patch";
> +      url = "https://gitlab.com/freedesktop-sdk/mirrors/gitlab/libtiff/libtiff/-/commit/eecb0712f4c3a5b449f70c57988260a667ddbdef.patch";

That's a good point @vcunat I think I was just being vacant, following the link from the CVE.
