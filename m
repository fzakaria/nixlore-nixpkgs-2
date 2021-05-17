From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Mon, 17 May 2021 19:50:29 +0000
Message-ID: <122828.rc633819745@nixpkgs.nixlore.dev>
In-Reply-To: <122828.rc633673730@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev> <122828.rc633673730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#discussion_r633819745
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmodelica/combined/default.nix b/pkgs/applications/science/misc/openmodelica/combined/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +    wrapProgram $out/bin/OMEdit \
> +      --prefix PATH : "${gnumake}/bin" \
> +      --prefix PATH : "${stdenv.cc}/bin" \
> +      --prefix LIBRARY_PATH : "${lib.makeLibraryPath [blas lapack]}" \
> +      --set-default OPENMODELICALIBRARY "${omlibrary}/lib/omlibrary"
> +    '';
> +}
> +

Done.
