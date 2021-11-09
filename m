From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: minor cleanup after review
Date: Tue, 09 Nov 2021 17:50:56 +0000
Message-ID: <144999.rc745866872@nixpkgs.nixlore.dev>
In-Reply-To: <144999.patch.6c2190f3980a@nixpkgs.nixlore.dev>
References: <144999@nixpkgs.nixlore.dev> <144999.patch.6c2190f3980a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144999#discussion_r745866872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/smpq/default.nix b/pkgs/applications/misc/smpq/default.nix
> @@ -1,11 +1,11 @@
> [...]
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    pname = "smpq";
>    version = "1.6";
>  
>    src = fetchurl {
> -    url = "https://launchpad.net/smpq/trunk/1.6/+download/smpq_1.6.orig.tar.gz";
> +    url = "https://launchpad.net/smpq/trunk/${version}/+download/${pname}_${version}.orig.tar.gz";

Not a big fan of substituting pname but not that important.
