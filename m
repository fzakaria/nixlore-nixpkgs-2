From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teip: init at 1.2.1
Date: Mon, 09 Aug 2021 05:46:08 +0000
Message-ID: <94094.rc684922551@nixpkgs.nixlore.dev>
In-Reply-To: <94094.patch.cbb5cbd8b28f@nixpkgs.nixlore.dev>
References: <94094@nixpkgs.nixlore.dev> <94094.patch.cbb5cbd8b28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94094#discussion_r684922551
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/teip/default.nix b/pkgs/tools/misc/teip/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    description = "Highly efficient \"Masking tape\" for standard input";
> +    longDescription = ''
> +      Select partial standard input and replace with the result of another command efficiently
> +    '';
> +    homepage = "https://github.com/greymd/teip";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ greymd ];
> +    platforms = platforms.x86_64;

Are you sure this won't build on other platforms? Also, I think this should be `x86_64-linux` or perhaps in your case I'd set `platforms.linux`.
