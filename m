From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jiten: init at 1.0.0
Date: Wed, 27 Jan 2021 22:56:50 +0000
Message-ID: <110900.rc565695547@nixpkgs.nixlore.dev>
In-Reply-To: <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
References: <110900@nixpkgs.nixlore.dev> <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110900#discussion_r565695547
X-GitHub-Login: obfusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jiten/default.nix b/pkgs/applications/misc/jiten/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    homepage = "https://github.com/obfusk/jiten";
> +    license = with licenses; [
> +      agpl3Plus               # code
> +      cc-by-sa-30             # jmdict/kanjidic
> +      unfreeRedistributable   # pitch data from wadoku is non-commercial :(
> +    ];
> +    maintainers = [ maintainers.obfusk ];
> +    platforms = platforms.linux;

I assume it works on `platforms.unix`, but I've only tested it on linux.
