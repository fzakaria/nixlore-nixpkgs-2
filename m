From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galene: init at 0.2
Date: Fri, 22 Jan 2021 02:28:08 +0000
Message-ID: <109414.rc562338874@nixpkgs.nixlore.dev>
In-Reply-To: <109414.patch.cea5fca27514@nixpkgs.nixlore.dev>
References: <109414@nixpkgs.nixlore.dev> <109414.patch.cea5fca27514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109414#discussion_r562338874
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/galene.nix b/nixos/modules/services/web-apps/galene.nix
> @@ -0,0 +1,187 @@
> [...]
> +      dataRootPath = mkOption {
> +        type = types.str;
> +        default = defaultDataRootPath;
> +        example = "/var/lib/galene/data";
> +        description = "Data directory.";
> +      };
> +
> +      groupsRootPath = mkOption {

Feel free to completely ignore this comment, but `groupsDir` (akin to `stateDir` and `dataDir`) "feels" more consistent with other NixOS option names to me.
