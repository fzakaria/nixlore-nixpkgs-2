From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Make redis URL configurable
Date: Wed, 22 Jul 2020 17:05:23 +0000
Message-ID: <93423.rc458947690@nixpkgs.nixlore.dev>
In-Reply-To: <93423.rc457716781@nixpkgs.nixlore.dev>
References: <93423@nixpkgs.nixlore.dev> <93423.rc457716781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93423#discussion_r458947690
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -311,6 +311,12 @@ in {
>          description = "Extra configuration in config/database.yml.";
>        };
>  
> +      redisUrl = mkOption {
> +        type = types.str;
> +        default = "redis://localhost:6379/";
> +        description = "Redis URL for all GitLab services except gitlab-shell";

Well, in that case, fine for me.
