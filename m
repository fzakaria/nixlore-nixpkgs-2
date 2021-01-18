From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nomad: add extraSettingsPaths option to nomad service
Date: Mon, 18 Jan 2021 21:46:41 +0000
Message-ID: <109761.rc559807204@nixpkgs.nixlore.dev>
In-Reply-To: <109761.patch.180006b23f82@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev> <109761.patch.180006b23f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761#discussion_r559807204
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -87,7 +99,8 @@ in
>        wantedBy = [ "multi-user.target" ];
>        wants = [ "network-online.target" ];
>        after = [ "network-online.target" ];
> -      restartTriggers = [ config.environment.etc."nomad.json".source ];
> +      restartTriggers = [ config.environment.etc."nomad.json".source ]

Does this work as expected?
