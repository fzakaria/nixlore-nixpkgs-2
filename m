From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Fri, 02 Sep 2022 13:57:19 +0000
Message-ID: <188949.rc961708141@nixpkgs.nixlore.dev>
In-Reply-To: <188949.rc961693142@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.rc961693142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r961708141
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk/default.nix b/nixos/modules/services/mail/listmonk/default.nix
> @@ -0,0 +1,181 @@
> [...]
> +              type = listOf str;
> +              default = [];
> +              description = lib.mdDoc "List of messengers, see: <https://github.com/knadh/listmonk/blob/master/models/settings.go#L64-L74> for options.";
> +            };
> +          };
> +        });
> +
> +        description = lib.mdDoc "Dynamic settings in the PostgreSQL database, set by a SQL script, see <https://github.com/knadh/listmonk/blob/master/schema.sql#L177-L230> for details.";

The docs do not provide guidance on how to configure externally the database settings, it is assumed to use the GUI manually
