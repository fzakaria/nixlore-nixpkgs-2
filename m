From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxopts: init at 2.2.1
Date: Thu, 28 Jan 2021 09:10:23 +0000
Message-ID: <110441.rc565928593@nixpkgs.nixlore.dev>
In-Reply-To: <110441.rc563782083@nixpkgs.nixlore.dev>
References: <110441@nixpkgs.nixlore.dev> <110441.rc563782083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110441#discussion_r565928593
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxxopts/default.nix b/pkgs/development/libraries/cxxopts/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jarro2783";
> +    repo = name;
> +    rev = "v${version}";
> +    sha256 = "0d3y747lsh1wkalc39nxd088rbypxigm991lk3j91zpn56whrpha";
> +  };
> +
> +  buildInputs = lib.optional enableUnicodeHelp [ icu.dev ];

Is there any documentation on this choosing process?
