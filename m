From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regpg: init at 1.11
Date: Sat, 25 Jun 2022 13:17:19 +0000
Message-ID: <178526.rc906680557@nixpkgs.nixlore.dev>
In-Reply-To: <178526.rc906680342@nixpkgs.nixlore.dev>
References: <178526@nixpkgs.nixlore.dev> <178526.rc906680342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178526#discussion_r906680557
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/regpg/default.nix b/pkgs/tools/security/regpg/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "GPG wrapper utility for storing secrets in VCS";
> +    homepage    = "https://dotat.at/prog/regpg/";
> +    license     = licenses.gpl3;
> +    platforms   = platforms.all;
> +    maintainers = with maintainers; [ "0xc45" ];

more like
```suggestion
    maintainers = with maintainers; [ _0xc45 ];
```
