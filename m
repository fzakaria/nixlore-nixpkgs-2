From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceFM: Avoid segfault when running under Wayland
Date: Tue, 09 Feb 2021 20:08:43 +0000
Message-ID: <112520.rc573201648@nixpkgs.nixlore.dev>
In-Reply-To: <112520.rc572910362@nixpkgs.nixlore.dev>
References: <112520@nixpkgs.nixlore.dev> <112520.rc572910362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112520#discussion_r573201648
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spacefm/default.nix b/pkgs/applications/misc/spacefm/default.nix
> @@ -4,7 +4,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "spacefm";
> -  version = "1.0.6";
> +  version = "1.0.6-1";

Searching through the code base, it seems the usual practice is using `unstable-DATE` or `VERSION-unstable-DATE`. I have updated the version using the latter format.
