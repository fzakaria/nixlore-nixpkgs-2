From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio-studio: init at 1.6.1
Date: Wed, 16 Feb 2022 14:46:11 +0000
Message-ID: <159212.rc808064583@nixpkgs.nixlore.dev>
In-Reply-To: <159212.rc806169516@nixpkgs.nixlore.dev>
References: <159212@nixpkgs.nixlore.dev> <159212.rc806169516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159212#discussion_r808064583
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/febio-studio/default.nix b/pkgs/applications/science/biology/febio-studio/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    sha256 = "sha256:0r6pg49i0q9idp7pjymj7mlxd63qjvmfvg0l7fmx87y1yd2hfw4h";
> +  };
> +  patches = [
> +    ./febio-studio-cmake.patch
> +  ];
> +
> +  cmakeFlags = [
> +    "-DQt_Root=${qt515.full}"

it all has to be in one folder for the cmake file to works, i figured that would be the easiest
