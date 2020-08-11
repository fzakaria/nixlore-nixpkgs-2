From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-json: init at 0.2.7
Date: Tue, 11 Aug 2020 09:19:33 +0000
Message-ID: <95156.rc468443188@nixpkgs.nixlore.dev>
In-Reply-To: <95156.patch.c17f7ef666ab@nixpkgs.nixlore.dev>
References: <95156@nixpkgs.nixlore.dev> <95156.patch.c17f7ef666ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95156#discussion_r468443188
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-json.nix b/pkgs/development/compilers/elm/packages/elm-json.nix
> @@ -0,0 +1,27 @@
> [...]
> +  verifyCargoDeps = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Install, upgrade and uninstall Elm dependencies";
> +    homepage = "https://github.com/zwilias/elm-json";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.turbomack ];
> +    platforms = platforms.linux;

I can't test MacOS at the moment and have a feeling there might be some additional changes needed in order to make this work on mac (Security framework linking etc). So for now we're going to support this only on linux.
