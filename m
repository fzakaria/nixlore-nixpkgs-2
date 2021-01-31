From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synergy: add types
Date: Sun, 31 Jan 2021 15:23:03 +0000
Message-ID: <111438.rc567441196@nixpkgs.nixlore.dev>
In-Reply-To: <111438.rc567432958@nixpkgs.nixlore.dev>
References: <111438@nixpkgs.nixlore.dev> <111438.rc567432958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111438#discussion_r567441196
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
> @@ -46,17 +48,20 @@ in
>          enable = mkEnableOption "the Synergy server (send keyboard and mouse events)";
>  
>          configFile = mkOption {
> +          type = types.path;

Yes, paths are unmergable strings starting with '/'
