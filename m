From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jquake: init at 1.6.1
Date: Mon, 14 Jun 2021 15:16:53 +0000
Message-ID: <126842.rc651043082@nixpkgs.nixlore.dev>
In-Reply-To: <126842.rc651031941@nixpkgs.nixlore.dev>
References: <126842@nixpkgs.nixlore.dev> <126842.rc651031941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126842#discussion_r651043082
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jquake/default.nix b/pkgs/applications/misc/jquake/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    mkdir -p $out/{bin,lib}
> +    mv JQuake.sh $out/bin/JQuake
> +    mv {JQuake.jar,JQuake_lib} $out/lib
> +    mv sounds $out/lib
> +
> +    mkdir -p $out/share/licenses
> +    mv LICENSE* $out/share/licenses

I didn't know where a more appropriate place could have been. Sorry, I never packaged something before. Should I put it in a jquake subdirectory?
