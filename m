From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Mon, 12 Sep 2022 14:22:05 +0000
Message-ID: <188949.rc968484599@nixpkgs.nixlore.dev>
In-Reply-To: <188949.rc968468399@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.rc968468399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r968484599
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,227 @@
> [...]
> +      ensureDatabases = [ "listmonk" ];
> +    };
> +
> +    users.users."listmonk" = {
> +      isSystemUser = true;
> +      group = "listmonk";
> +    };
> +    users.groups."listmonk" = { };

Indeed, that was my goal, just removed it
