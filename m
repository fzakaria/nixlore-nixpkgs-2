From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regpg: init at 1.11
Date: Sat, 25 Jun 2022 14:28:39 +0000
Message-ID: <178526.rc906690283@nixpkgs.nixlore.dev>
In-Reply-To: <178526.rc906689988@nixpkgs.nixlore.dev>
References: <178526@nixpkgs.nixlore.dev> <178526.rc906689988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178526#discussion_r906690283
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/regpg/default.nix b/pkgs/tools/security/regpg/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "GPG wrapper utility for storing secrets in VCS";
> +    homepage = "https://dotat.at/prog/regpg";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;

Seems perl is `platforms.all` too, so I guess this is irrelevant.
