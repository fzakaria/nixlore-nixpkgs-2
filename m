From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Sun, 04 Sep 2022 13:08:38 +0000
Message-ID: <188949.rc962311601@nixpkgs.nixlore.dev>
In-Reply-To: <188949.rc962303942@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.rc962303942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r962311601
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,212 @@
> [...]
> +        type = types.bool;
> +        default = true;
> +        description = lib.mdDoc ''
> +          Database settings will be reset to the value set in this module if this is not enabled.
> +          Enable this if you want to persist changes you have done in the application.
> +        '';
> +      };
> +      databaseSettings = mkOption {

Addressed.
