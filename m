From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: start emacs service with the graphical-session
Date: Sun, 30 Jul 2023 08:41:18 +0000
Message-ID: <246008.rc1278532207@nixpkgs.nixlore.dev>
In-Reply-To: <246008.rc1278305172@nixpkgs.nixlore.dev>
References: <246008@nixpkgs.nixlore.dev> <246008.rc1278305172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246008#discussion_r1278532207
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
> @@ -80,6 +80,15 @@ in
>          using the EDITOR environment variable.
>        '';
>      };
> +
> +    startWithGraphical = mkOption {

or just take hm's approach and make that session configurable instead of introduce a new bool option
https://github.com/nix-community/home-manager/pull/3010
