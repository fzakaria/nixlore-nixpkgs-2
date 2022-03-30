From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glslViewer: 1.6.8 -> 2.0.5
Date: Wed, 30 Mar 2022 06:30:15 +0000
Message-ID: <164489.rc838164411@nixpkgs.nixlore.dev>
In-Reply-To: <164489.rc838031375@nixpkgs.nixlore.dev>
References: <164489@nixpkgs.nixlore.dev> <164489.rc838031375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164489#discussion_r838164411
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
> @@ -1,53 +1,41 @@
> [...]
> -    homepage = "http://patriciogonzalezvivo.com/2015/glslViewer/";
> -    license = licenses.bsd3;
> -    platforms = platforms.linux ++ platforms.darwin;
> -    maintainers = [ maintainers.hodapp ];
> +      description = "Live GLSL coding renderer";
> +      homepage = "http://patriciogonzalezvivo.com/2015/glslViewer/";
> +      license = licenses.bsd3;
> +      platforms = platforms.linux ++ platforms.darwin;

The project description says it can be built within linux and mac, it says nothing about other UNIX platforms so I'm not sure if it's safe to assume it.
