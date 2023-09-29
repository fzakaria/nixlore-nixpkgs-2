From: "wietsedv" <wietsedv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init module
Date: Fri, 29 Sep 2023 11:06:36 +0000
Message-ID: <258012.rc1341234367@nixpkgs.nixlore.dev>
In-Reply-To: <258012.rc1341169719@nixpkgs.nixlore.dev>
References: <258012@nixpkgs.nixlore.dev> <258012.rc1341169719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258012#discussion_r1341234367
X-GitHub-Login: wietsedv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,97 @@
> [...]
> +        type = types.package;
> +      };
> +
> +      dataDir = mkOption {
> +        description = "Path to Audiobookshelf config and metadata.";
> +        default = "/var/lib/audiobookshelf";
> +        type = types.path;
> +      };

There is not. I have changed `dataDir` to be a name inside of `/var/lib`. This option is one of those nixpkgs conventions that lack standardization, so I find it difficult to know what to do with it.
