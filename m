From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add (aws) s3 as media backend for Mastodon
Date: Fri, 25 Nov 2022 23:26:40 +0000
Message-ID: <202901.rc1032709399@nixpkgs.nixlore.dev>
In-Reply-To: <202901@nixpkgs.nixlore.dev>
References: <202901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202901#discussion_r1032709399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -403,6 +409,44 @@ in {
> [...]
> +        };
> +        accessKeyID = lib.mkOption {
> +          description = lib.mdDoc "aws access key ID.";
> +          type = lib.types.str;
> +        };
> +      };
> +
> +      s3 = {

Those are missing descriptions
