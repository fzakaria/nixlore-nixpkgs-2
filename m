From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] babeld: 1.9.2 -> 1.10
Date: Tue, 27 Apr 2021 11:52:09 +0000
Message-ID: <120791.rc621134105@nixpkgs.nixlore.dev>
In-Reply-To: <120791.patch.d0b3735c0e1d@nixpkgs.nixlore.dev>
References: <120791@nixpkgs.nixlore.dev> <120791.patch.d0b3735c0e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120791#discussion_r621134105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/babeld/default.nix b/pkgs/tools/networking/babeld/default.nix
> @@ -2,21 +2,13 @@
> [...]
> -    url = "http://www.pps.univ-paris-diderot.fr/~jch/software/files/${pname}-${version}.tar.gz";
> -    sha256 = "01vzhrspnm4sy9ggaz9n3bfl5hy3qlynr218j3mdcddzm3h00kqm";
> +    url = "https://www.irif.fr/~jch//software/files/${pname}-${version}.tar.gz";
> +    sha256 = "1sld5bbig2pkcr4zrdpvfzifc6a3lc8i8kdzk5ryjh166844mxd5";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
