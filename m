From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Sat, 01 Apr 2023 00:12:29 +0000
Message-ID: <220761.rc1155018908@nixpkgs.nixlore.dev>
In-Reply-To: <220761.patch.a4eebda62e3e@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev> <220761.patch.a4eebda62e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#discussion_r1155018908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/picosnitch/default.nix b/pkgs/tools/networking/picosnitch/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "picosnitch";
> +  version = "0.12.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/elesiuta/picosnitch/releases/download/v${version}/picosnitch.tar.gz";
> +    sha256 = "92bfa7c75d94a07669d54a62f0e4cc190c3989c7990bc286fdab9f7ae347f336";
> +  };

Can we use fetchFromGitHub instead? Do we need to generate some files?
