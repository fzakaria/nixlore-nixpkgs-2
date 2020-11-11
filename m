From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: init at 201003
Date: Wed, 11 Nov 2020 01:31:16 +0000
Message-ID: <103253.rc520996507@nixpkgs.nixlore.dev>
In-Reply-To: <103253.rc520967215@nixpkgs.nixlore.dev>
References: <103253@nixpkgs.nixlore.dev> <103253.rc520967215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103253#discussion_r520996507
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LAStools/default.nix b/pkgs/development/libraries/LAStools/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Software for rapid LiDAR processing";
> +    homepage = http://lastools.org/;
> +    license = stdenv.lib.licenses.unfree;

fixed in 81aecae19e628d756aeef031c7e57558b9ded030
