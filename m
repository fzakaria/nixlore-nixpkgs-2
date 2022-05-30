From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: make more secrets persistent
Date: Mon, 30 May 2022 20:31:36 +0000
Message-ID: <108676.rc885067640@nixpkgs.nixlore.dev>
In-Reply-To: <108676.rc874742666@nixpkgs.nixlore.dev>
References: <108676@nixpkgs.nixlore.dev> <108676.rc874742666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108676#discussion_r885067640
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

Yeah, noticed that later, too but it is a bit complicated and can be easily miss understood.
