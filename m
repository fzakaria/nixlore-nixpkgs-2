From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-server: init at 1.2020.14
Date: Wed, 08 Jul 2020 00:45:45 +0000
Message-ID: <92582.rc451220161@nixpkgs.nixlore.dev>
In-Reply-To: <92582.patch.e340e24d3a8c@nixpkgs.nixlore.dev>
References: <92582@nixpkgs.nixlore.dev> <92582.patch.e340e24d3a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92582#discussion_r451220161
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/plantuml-server/default.nix b/pkgs/tools/misc/plantuml-server/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildCommand = ''
> +    mkdir -p "$out/webapps"
> +    cp "$src" "$out/webapps/plantuml.war"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A web application to generate UML diagrams on-the-fly.";
> +    homepage = https://plantuml.com/;

Unquoted URL syntax is deprecated by [RFC 45](https://github.com/NixOS/rfcs/pull/45):
```suggestion
    homepage = "https://plantuml.com/";
```
