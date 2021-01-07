From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 15:12:11 +0000
Message-ID: <108562.rc553388400@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.c45d56ab7e6e@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.c45d56ab7e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553388400
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://octave.sourceforge.io/${pname}/index.html";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ KarlJoad ];
> +    description = "Adds symbolic calculation features to GNU Octave";
> +  };
> +}).overrideAttrs (oldAttrs: rec {

Why building and then overriding? :)
