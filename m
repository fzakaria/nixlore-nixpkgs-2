From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: rename from ipfs
Date: Sun, 21 Aug 2022 01:18:22 +0000
Message-ID: <183349.rc950767992@nixpkgs.nixlore.dev>
In-Reply-To: <183349.patch.eefaaf41d67e@nixpkgs.nixlore.dev>
References: <183349@nixpkgs.nixlore.dev> <183349.patch.eefaaf41d67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183349#discussion_r950767992
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -626,6 +626,10 @@ mapAliases ({
>    interfacer = throw "interfacer is deprecated and archived by upstream"; # Added 2022-04-05
>    inter-ui = inter; # Added 2021-03-27
>    iops = throw "iops was removed: upstream is gone"; # Added 2022-02-06
> +  ipfs = throw "ipfs has been renamed to kubo"; # Added 2022-08-20
> +  ipfs-migrator-all-fs-repo-migrations = throw "ipfs-migrator-all-fs-repo-migrations has been renamed to kubo-migrator-all-fs-repo-migrations"; # Added 2022-08-20
> +  ipfs-migrator-unwrapped = throw "ipfs-migrator-unwrapped has been renamed to kubo-migrator-unwrapped"; # Added 2022-08-20
> +  ipfs-migrator = throw "ipfs-migrator has been renamed to kubo-migrator"; # Added 2022-08-20

Great, aliased
