From: "maxgitt" <maxgitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the permissions for the datadog-agent need to be modifiable
Date: Mon, 29 Jun 2020 23:12:11 +0000
Message-ID: <91649.rc447310633@nixpkgs.nixlore.dev>
In-Reply-To: <91649.rc446668952@nixpkgs.nixlore.dev>
References: <91649@nixpkgs.nixlore.dev> <91649.rc446668952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91649#discussion_r447310633
X-GitHub-Login: maxgitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -201,6 +201,16 @@ in {
>            excluded_interfaces = [ "lo" "lo0" ]; } ];
>        };
>      };
> +
> +    permissions = mkOption {

yeah looks like you're right. I have this unused datadog user.
![datadog_user](https://user-images.githubusercontent.com/12566063/86064658-89b1b280-ba22-11ea-9393-7867622221cc.png)

Maybe I'm asking the wrong question here. Perhaps it should be, **Why can't datadog access disk metrics?**
