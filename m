From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add `enableAgentMode` option
Date: Tue, 05 Dec 2023 12:21:58 +0000
Message-ID: <226923.rc1415518764@nixpkgs.nixlore.dev>
In-Reply-To: <226923.patch.5c6c35d0f807@nixpkgs.nixlore.dev>
References: <226923@nixpkgs.nixlore.dev> <226923.patch.5c6c35d0f807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226923#discussion_r1415518764
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -1612,6 +1617,8 @@ in
>        '';
>      };
>  
> +    enableAgentMode = mkEnableOption (lib.mdDoc "Enables agent mode.");

`mkEnableOption` starts the phrase with `Whether to enable` and ends with a period already, so the only thing you need is `"agent mode"` here.
