From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blahtexml: init at 0.9+unstable=20200516
Date: Sun, 28 Nov 2021 22:45:35 +0000
Message-ID: <147594.rc757962367@nixpkgs.nixlore.dev>
In-Reply-To: <147594.patch.89158eae0756@nixpkgs.nixlore.dev>
References: <147594@nixpkgs.nixlore.dev> <147594.patch.89158eae0756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147594#discussion_r757962367
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/blahtexml/default.nix b/pkgs/tools/typesetting/tex/blahtexml/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "A TeX to MathML converter";
> +    longDescription = ''
> +      Blahtex is a program written in C++, which converts an equation given in a syntax close to TeX into MathML. It is designed by David Harvey and is aimed at supporting equations in MediaWiki.
> +
> +      Blahtexml is a simple extension of blahtex, written by Gilles Van Assche. In addition to the functionality of blahtex, blahtexml has XML processing in mind and is able to process a whole XML document into another XML document. Instead of converting only one formula at a time, blahtexml can convert all the formulas of the given XML file into MathML.
> +    '';
> +    homepage = "http://gva.noekeon.org/blahtexml/";

Usually I put `homepage` first, but it is merely optional.
