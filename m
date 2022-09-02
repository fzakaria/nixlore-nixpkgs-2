From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Fri, 02 Sep 2022 13:56:50 +0000
Message-ID: <188949.rc961707621@nixpkgs.nixlore.dev>
In-Reply-To: <188949.rc961692789@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.rc961692789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r961707621
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk/default.nix b/nixos/modules/services/mail/listmonk/default.nix
> @@ -0,0 +1,181 @@
> [...]
> +              default = [];
> +              description = lib.mdDoc "List of bounce mailboxes";
> +            };
> +
> +            messengers = mkOption {
> +              type = listOf str;
> +              default = [];
> +              description = lib.mdDoc "List of messengers, see: <https://github.com/knadh/listmonk/blob/master/models/settings.go#L64-L74> for options.";

The doc page does not provide guidance on how to fill these fields: https://listmonk.app/docs/messengers/
