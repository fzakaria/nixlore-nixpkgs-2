From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.jsonb_deep_sum: init at unstable-2021-12-24
Date: Sat, 16 Apr 2022 00:02:32 +0000
Message-ID: <168701.rc851560180@nixpkgs.nixlore.dev>
In-Reply-To: <168701@nixpkgs.nixlore.dev>
References: <168701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168701#discussion_r851560180
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1002,6 +1002,7 @@ mapAliases ({
>  
>    # postgresql plugins
>    cstore_fdw = postgresqlPackages.cstore_fdw;
> +  jsonb_deep_sum = postgresqlPackages.jsonb_deep_sum;

This alias is not necessary, please remove it. Besides that, LGTM
