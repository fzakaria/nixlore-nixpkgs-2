From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trace-cmd: 2.9-dev -> 2.9.1+2, kernelshark: 1.1 -> 1.2
Date: Sun, 21 Mar 2021 22:50:00 +0000
Message-ID: <115925.rc598351079@nixpkgs.nixlore.dev>
In-Reply-To: <115925.rc598332191@nixpkgs.nixlore.dev>
References: <115925@nixpkgs.nixlore.dev> <115925.rc598332191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115925#discussion_r598351079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/default.nix b/pkgs/os-specific/linux/trace-cmd/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchgit, asciidoc, docbook_xsl, libxslt }:
>  stdenv.mkDerivation {
>    pname = "trace-cmd";
> -  version = "2.9-dev";
> +  version = "2.9.1+2";           # 2.9.1 + two "fix" commits

They have release tags. We just fetch the release tag and use the version number in the tag. Then we don't need special new version numbers.
