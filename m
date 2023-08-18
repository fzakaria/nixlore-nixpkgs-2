From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-make: init at 0.6.0
Date: Fri, 18 Aug 2023 19:50:46 +0000
Message-ID: <250019.rc1298818367@nixpkgs.nixlore.dev>
In-Reply-To: <250019.patch.165695cee4ec@nixpkgs.nixlore.dev>
References: <250019@nixpkgs.nixlore.dev> <250019.patch.165695cee4ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250019#discussion_r1298818367
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fzf-make/default.nix b/pkgs/shells/fzf-make/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Fuzzy finder for Makefile";
> +    homepage = "https://github.com/kyu08/fzf-make";
> +    license = [ licenses.mit ];
> +    maintainers = [ maintainers.sigmanificient ];
> +    platforms = platforms.unix;
> +  };

Don't forget `meta.mainProgram`.
