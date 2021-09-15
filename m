From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trenchbroom, ericw-tools: init
Date: Wed, 15 Sep 2021 22:15:20 +0000
Message-ID: <138042.rc709612291@nixpkgs.nixlore.dev>
In-Reply-To: <138042.rc709542846@nixpkgs.nixlore.dev>
References: <138042@nixpkgs.nixlore.dev> <138042.rc709542846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138042#discussion_r709612291
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/trenchbroom/default.nix b/pkgs/applications/misc/trenchbroom/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ver = {
> +    year = "2021";
> +    number = "1";
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "TrenchBroom";
> +  version = with ver; "${year}.${number}";

Done. Thanks @SuperSandro2000
