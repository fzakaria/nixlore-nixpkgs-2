From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 00:56:14 +0000
Message-ID: <101127.rc525624707@nixpkgs.nixlore.dev>
In-Reply-To: <101127.patch.536db50104b9@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.patch.536db50104b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525624707
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -34,7 +34,7 @@ in
>  
>      environment.variables = mkOption {
>        default = {};
> -      example = { EDITOR = "nvim"; VISUAL = "nvim"; };
> +      example = { MANWIDTH = "72"; POSIXLY_CORRECT = "yes"; };

As discussed briefly over IRC, let's aim the possible `POSIXLY_CORRECT` footgun away from user's foot.

[`NO_COLOR`](https://no-color.org/) is benign enough.
