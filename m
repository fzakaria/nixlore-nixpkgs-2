From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbpfan: revise defaults
Date: Wed, 20 Sep 2023 06:36:09 +0000
Message-ID: <246173.rc1331071782@nixpkgs.nixlore.dev>
In-Reply-To: <246173.rc1320727130@nixpkgs.nixlore.dev>
References: <246173@nixpkgs.nixlore.dev> <246173.rc1320727130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246173#discussion_r1331071782
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
> @@ -70,13 +73,6 @@ in {
>    ];
>  
>    config = mkIf cfg.enable {
> -    services.mbpfan.settings = mkIf cfg.aggressive {

Done
