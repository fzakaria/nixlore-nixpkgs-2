From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxygen: 1.8.19 -> 1.8.20
Date: Sun, 01 Nov 2020 17:27:46 +0000
Message-ID: <102196.rc515648765@nixpkgs.nixlore.dev>
In-Reply-To: <102196.rc515594698@nixpkgs.nixlore.dev>
References: <102196@nixpkgs.nixlore.dev> <102196.rc515594698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102196#discussion_r515648765
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
> @@ -1,15 +1,14 @@
> [...]
> +  pname = "doxygen";
> +  version = "1.8.20";
> +
> +  src = fetchFromGitHub {
> +    owner = "doxygen";
> +    repo = "doxygen";
> +    rev = "Release_${stdenv.lib.replaceStrings [ "." ] [ "_" ] version}";
> +    sha256 = "17chvi3i80rj4750smpizf562xjzd2xcv5rfyh997pyvc1zbq5rh";

Right, nevermind that part then. I can also revert to fetchurl, if that's preferred, although I can see arguments for and against both ways.
