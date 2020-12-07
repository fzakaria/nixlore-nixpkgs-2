From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inchi: init at 1.05
Date: Mon, 07 Dec 2020 22:22:21 +0000
Message-ID: <104636.rc537877787@nixpkgs.nixlore.dev>
In-Reply-To: <104636.patch.35bab12ed08e@nixpkgs.nixlore.dev>
References: <104636@nixpkgs.nixlore.dev> <104636.patch.35bab12ed08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104636#discussion_r537877787
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/inchi/default.nix b/pkgs/development/libraries/inchi/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    };
> +  in ''
> +    unzip '${src-doc}'
> +    install -m 644 INCHI-1-DOC/*.pdf $doc/share
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    inherit version;

`version` is not needed in `meta`.
