From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lndmanage: init at 0.11.0
Date: Mon, 22 Mar 2021 20:12:51 +0000
Message-ID: <117268.rc599042001@nixpkgs.nixlore.dev>
In-Reply-To: <117268.rc599034977@nixpkgs.nixlore.dev>
References: <117268@nixpkgs.nixlore.dev> <117268.rc599034977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117268#discussion_r599042001
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lndmanage.nix b/pkgs/applications/blockchains/lndmanage.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  meta = with lib; {
> +    description = "Channel management tool for lightning network daemon (LND) operators";
> +    homepage = src.meta.homepage;

Fixed in c9405e3ad6fd6a26db46ed82eb59a401bdbb226b
