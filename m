From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update darwin sdk hashes
Date: Thu, 26 Jan 2023 15:38:05 +0000
Message-ID: <210449.rc1088011859@nixpkgs.nixlore.dev>
In-Reply-To: <210449.rc1087954113@nixpkgs.nixlore.dev>
References: <210449@nixpkgs.nixlore.dev> <210449.rc1087954113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210449#discussion_r1088011859
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -146,7 +146,7 @@ let
>        then stdenv.fetchurlBoot
>        else fetchurl;
>    in fetch {
> -    url = "http://www.opensource.apple.com/tarballs/${pname}/${pname}-${version}.tar.gz";
> +    url = "https://github.com/apple-oss-distributions/${pname}/archive/refs/tags/${pname}-${version}.tar.gz";

I've fixed the others, but this one seems tricky.
