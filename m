From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanjidraw: init at 0.2.3
Date: Mon, 05 Jul 2021 18:32:59 +0000
Message-ID: <128922.rc664084262@nixpkgs.nixlore.dev>
In-Reply-To: <128922.rc663429739@nixpkgs.nixlore.dev>
References: <128922@nixpkgs.nixlore.dev> <128922.rc663429739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128922#discussion_r664084262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kanjidraw/default.nix b/pkgs/applications/misc/kanjidraw/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    '';
> +    homepage = "https://github.com/obfusk/kanjidraw";
> +    license = with licenses; [
> +      agpl3Plus     # code
> +      cc-by-sa-30   # data.json
> +    ];
> +    maintainers = [ maintainers.obfusk ];
> +    platforms = platforms.unix;

https://github.com/NixOS/nixpkgs/blob/e77fda35583705bb20fcb5f7be9b2cffb7448fe2/pkgs/development/interpreters/python/mk-python-derivation.nix#L177
