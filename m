From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Tue, 27 Oct 2020 01:03:51 +0000
Message-ID: <101796.rc512355826@nixpkgs.nixlore.dev>
In-Reply-To: <101796.patch.87d7a060c296@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.patch.87d7a060c296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r512355826
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libticables2/default.nix b/pkgs/development/libraries/libticables2/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +      LABEL="libticables_end"
> +    EOF
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    changelog = "http://lpg.ticalc.org/prj_tilp/news.html";
> +    description = "This library is part of the TILP framework";

Suggest change `TILP` to `TiLP`.
