From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.generic: init at v0.1
Date: Mon, 10 Aug 2020 09:43:46 +0000
Message-ID: <95059.rc467793661@nixpkgs.nixlore.dev>
In-Reply-To: <95059.patch.c63ece099885@nixpkgs.nixlore.dev>
References: <95059@nixpkgs.nixlore.dev> <95059.patch.c63ece099885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95059#discussion_r467793661
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/generic/default.nix b/pkgs/development/libraries/agda/generic/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "04a878g0af0pkaxasz4x6cqqh5y0js5d9pv7vf6dd0dq3w0qn1ks";
> +  };
> +
> +  buildInputs = [
> +    standard-library
> +  ];
> +
> +  # # everythingFile = "src/Generic/Main.agda";

I guess you want to remove these comments
