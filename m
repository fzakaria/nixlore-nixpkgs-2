From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move objectstore options into settings
Date: Wed, 02 Apr 2025 08:02:47 +0000
Message-ID: <245352.rc2024290385@nixpkgs.nixlore.dev>
In-Reply-To: <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
References: <245352@nixpkgs.nixlore.dev> <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245352#discussion_r2024290385
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -275,6 +257,53 @@ in {
> [...]
> +          "arguments": {
> +            "secret": "mysecret123"
> +          }
> +        }
> +      }
> +    '')
> +    (mkRemovedOptionModule [ "services" "nextcloud" "config" "objectstore" "sseCKeyFile" ] ''
> +      Specify this objectstore secret using the secretFile option. Inside this JSON-file the secret is set

please use the full option name of this file.
