From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbpfan: revise defaults
Date: Wed, 13 Sep 2023 21:04:16 +0000
Message-ID: <246173.rc1325076413@nixpkgs.nixlore.dev>
In-Reply-To: <246173.rc1320726964@nixpkgs.nixlore.dev>
References: <246173@nixpkgs.nixlore.dev> <246173.rc1320726964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246173#discussion_r1325076413
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
> @@ -24,10 +24,10 @@ in {
>        description = lib.mdDoc "If true, sets the log level to verbose.";
>      };
>  
> -    aggressive = mkOption {

You mean not remove the option?
