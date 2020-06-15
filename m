From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.ldbus: init at scm-0
Date: Mon, 15 Jun 2020 22:47:32 +0000
Message-ID: <90542.rc440488385@nixpkgs.nixlore.dev>
In-Reply-To: <90542.rc440485481@nixpkgs.nixlore.dev>
References: <90542@nixpkgs.nixlore.dev> <90542.rc440485481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90542#discussion_r440488385
X-GitHub-Login: Pablo1107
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

Done. I'm actually using the other packages as examples to do this, what part of the documentation you're referring to?
