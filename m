From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: make more secrets persistent
Date: Tue, 17 May 2022 12:20:45 +0000
Message-ID: <108676.rc874742666@nixpkgs.nixlore.dev>
In-Reply-To: <108676.patch.3f9579df1473@nixpkgs.nixlore.dev>
References: <108676@nixpkgs.nixlore.dev> <108676.patch.3f9579df1473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108676#discussion_r874742666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -349,7 +349,7 @@ in
>          {
>            DOMAIN = cfg.domain;
>            STATIC_ROOT_PATH = cfg.staticRootPath;
> -          LFS_JWT_SECRET = "#jwtsecret#";
> +          LFS_JWT_SECRET = "#lfsjwtsecret#";

Does this mean that if I don't change the secrets I would be using this well known secret? That sounds scary.
