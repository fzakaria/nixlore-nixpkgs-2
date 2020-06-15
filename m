From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.ldbus: init at scm-0
Date: Mon, 15 Jun 2020 22:38:56 +0000
Message-ID: <90542.rc440485481@nixpkgs.nixlore.dev>
In-Reply-To: <90542.patch.7f4fe4a0661b@nixpkgs.nixlore.dev>
References: <90542@nixpkgs.nixlore.dev> <90542.patch.7f4fe4a0661b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90542#discussion_r440485481
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -76,6 +76,17 @@ with super;
>      */
>    });
>  
> +  ldbus = super.ldbus.override({
> +    extraVariables = ''

this is now a set, (check pkgs/development/interpreters/lua-5/build-lua-package.nix). If the doc is wrong tell me.
