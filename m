From: "GWspekulatius" <GWspekulatius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: remove serialSpeed option
Date: Fri, 19 Nov 2021 09:25:31 +0000
Message-ID: <146525.rc753009210@nixpkgs.nixlore.dev>
In-Reply-To: <146525.rc752601976@nixpkgs.nixlore.dev>
References: <146525@nixpkgs.nixlore.dev> <146525.rc752601976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146525#discussion_r753009210
X-GitHub-Login: GWspekulatius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -92,17 +92,6 @@ in
>          '';
>        };
>  
> -      serialSpeed = mkOption {

Done. Thanks for the suggestion.
