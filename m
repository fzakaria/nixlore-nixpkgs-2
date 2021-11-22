From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beret: remove
Date: Mon, 22 Nov 2021 14:18:33 +0000
Message-ID: <146312.rc754320535@nixpkgs.nixlore.dev>
In-Reply-To: <146312.patch.922661273c38@nixpkgs.nixlore.dev>
References: <146312@nixpkgs.nixlore.dev> <146312.patch.922661273c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146312#discussion_r754320535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -76,6 +76,7 @@ mapAliases ({
>    bazaarTools = throw "bazaar has been deprecated by breezy."; # added 2020-04-19
>    bcat = throw "bcat has been removed because upstream is dead"; # added 2021-08-22
>    beegfs = throw "beegfs has been removed."; # added 2019-11-24
> +  beret = throw "beret has been removed"; # added 2021-11-16

This is missing the motivation.
