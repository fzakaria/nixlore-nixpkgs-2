From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlr-protocols: init at unstable-2021-11-01
Date: Thu, 25 Nov 2021 14:41:53 +0000
Message-ID: <147296.rc756948309@nixpkgs.nixlore.dev>
In-Reply-To: <147296.patch.3664cbde798a@nixpkgs.nixlore.dev>
References: <147296@nixpkgs.nixlore.dev> <147296.patch.3664cbde798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147296#discussion_r756948309
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20115,6 +20115,8 @@ with pkgs;
>  
>    wiredtiger = callPackage ../development/libraries/wiredtiger { };
>  
> +  wlr-protocols = callPackage ../development/libraries/wlroots/protocols.nix { };

The package definition should live in an directory that has the same name as the attribute name (`wlr-protocols`). Also I'm not sold on putting it into the wlroots directory. Is it really that integral to wlroots that we can't put it into `pkgs/development/libraries/wlr-protocols/default.nix`?
