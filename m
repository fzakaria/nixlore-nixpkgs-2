From: "melias122" <melias122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvbcsa: add package
Date: Mon, 18 Apr 2022 18:01:36 +0000
Message-ID: <168617.rc852299526@nixpkgs.nixlore.dev>
In-Reply-To: <168617.rc851574538@nixpkgs.nixlore.dev>
References: <168617@nixpkgs.nixlore.dev> <168617.rc851574538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168617#discussion_r852299526
X-GitHub-Login: melias122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdvbcsa/default.nix b/pkgs/development/libraries/libdvbcsa/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  pname = "libdvbcsa";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "http://get.videolan.org/libdvbcsa/${version}/${pname}-${version}.tar.gz";
> +    sha256 = "4db78af5cdb2641dfb1136fe3531960a477c9e3e3b6ba19a2754d046af3f456d";
> +  };
> +

Done
