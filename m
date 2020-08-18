From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-plantuml-filter: init at 0.1.2
Date: Tue, 18 Aug 2020 02:02:36 +0000
Message-ID: <95143.rc471870509@nixpkgs.nixlore.dev>
In-Reply-To: <95143.rc470859331@nixpkgs.nixlore.dev>
References: <95143@nixpkgs.nixlore.dev> <95143.rc470859331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95143#discussion_r471870509
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7240,6 +7240,8 @@ in {
>  
>    pandoc-attributes = callPackage ../development/python-modules/pandoc-attributes { };
>  
> +  pandoc-plantuml-filter = callPackage ../development/python-modules/pandoc-plantuml-filter { };

Do we keep the alias here or do we change the alias to a top level package?
