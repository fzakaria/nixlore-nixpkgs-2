From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blahtexml: init at 0.9+unstable=20200516
Date: Sun, 28 Nov 2021 22:44:48 +0000
Message-ID: <147594.rc757962269@nixpkgs.nixlore.dev>
In-Reply-To: <147594.patch.89158eae0756@nixpkgs.nixlore.dev>
References: <147594@nixpkgs.nixlore.dev> <147594.patch.89158eae0756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147594#discussion_r757962269
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/blahtexml/default.nix b/pkgs/tools/typesetting/tex/blahtexml/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    install -D -t "$out/bin" blahtex blahtexml
> +    install -m644 -D -t "$doc/share/doc/blahtexml" Documentation/manual.pdf
> +  '';
> +
> +  meta = with lib; {
> +    description = "A TeX to MathML converter";
> +    longDescription = ''
> +      Blahtex is a program written in C++, which converts an equation given in a syntax close to TeX into MathML. It is designed by David Harvey and is aimed at supporting equations in MediaWiki.

Break it in 80-char limit, please.
Even in the web interface it is impossible to read until the end of the line.
