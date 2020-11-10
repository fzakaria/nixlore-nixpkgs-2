From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: init at 201003
Date: Tue, 10 Nov 2020 18:23:15 +0000
Message-ID: <103253.rc520775485@nixpkgs.nixlore.dev>
In-Reply-To: <103253.rc520416335@nixpkgs.nixlore.dev>
References: <103253@nixpkgs.nixlore.dev> <103253.rc520416335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103253#discussion_r520775485
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LAStools/default.nix b/pkgs/development/libraries/LAStools/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = {
> +    description = "Software for rapid LiDAR processing";
> +    homepage = http://lastools.org/;
> +    license = stdenv.lib.licenses.unfree;
> +    maintainers = [ stdenv.lib.maintainers.stephenwithph ];
> +    platforms = stdenv.lib.platforms.unix;
> +  };

fixed in 98678aff74380901114a6769adc2b161426461dd
