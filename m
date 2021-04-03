From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 03 Apr 2021 02:35:36 +0000
Message-ID: <113244.rc606605111@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r606605111
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/todo.nix b/nixos/modules/services/misc/sourcehut/todo.nix
> @@ -0,0 +1,150 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = with scfg; lib.mkIf (cfg.enable && elem "todo" cfg.services) {
> +    users = {
> +      users = {
> +        "${user}" = {

`isSystemUser`.
