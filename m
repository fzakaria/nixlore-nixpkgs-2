From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 3.4.1 -> 3.7.10
Date: Wed, 01 Jul 2020 09:57:59 +0000
Message-ID: <91589.rc448253922@nixpkgs.nixlore.dev>
In-Reply-To: <91589.rc446556022@nixpkgs.nixlore.dev>
References: <91589@nixpkgs.nixlore.dev> <91589.rc446556022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91589#discussion_r448253922
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -2,11 +2,11 @@
> [...]
> +  version = "3.7.10";
>  
>    src = fetchurl {
> -    sha256 = "1pppi4jbkkj641cdynmc35jaj40jjicw7gj75ran5qs5886jcblc";
> -    url = "mirror://samba/ccache/${pname}-${version}.tar.xz";
> +    sha256 = "0a7dajdpnh14nmd10ji897rzqn6847lr36hdbig2rv7sxbc6d58c";
> +    url = "https://github.com/ccache/${pname}/releases/download/v${version}/${pname}-${version}.tar.xz";
>    };

I'm using `fetchFromGitHub` now, which required adding a `asciidoc` and `gperf` build-time dependencies. I assume those come pre-processed when using a source distribution.
