From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inchi: init at 1.05
Date: Mon, 07 Dec 2020 22:22:47 +0000
Message-ID: <104636.rc537878085@nixpkgs.nixlore.dev>
In-Reply-To: <104636.patch.35bab12ed08e@nixpkgs.nixlore.dev>
References: <104636@nixpkgs.nixlore.dev> <104636.patch.35bab12ed08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104636#discussion_r537878085
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/inchi/default.nix b/pkgs/development/libraries/inchi/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    inherit version;
> +    homepage = "https://www.inchi-trust.org/";
> +    description = "The IUPAC International Chemical Identifier library";
> +    license = licenses.lgpl2Plus;
> +    platforms = platforms.all;

There should also be a maintainer field.
