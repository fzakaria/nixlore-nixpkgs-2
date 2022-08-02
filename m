From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.protobuf: init at 0.4.0
Date: Tue, 02 Aug 2022 21:02:08 +0000
Message-ID: <184637.rc936024209@nixpkgs.nixlore.dev>
In-Reply-To: <184637.rc936011918@nixpkgs.nixlore.dev>
References: <184637@nixpkgs.nixlore.dev> <184637.rc936011918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184637#discussion_r936024209
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -39,6 +39,7 @@ lua-cmsgpack,,,,,,
>  lua-iconv,,,,,,
>  lua-lsp,,,,,,
>  lua-messagepack,,,,,,
> +lua-protobuf,,,,,,

you confound with the serpent MR.  update.py takes care of adding the "maintainer" line to generated.nix but to avoid rerunning update.py, add the line manually:    
`maintainers = with lib.maintainers; [ lockejean ];`
