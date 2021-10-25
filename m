From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/display-managers: add session type
Date: Mon, 25 Oct 2021 17:08:15 +0000
Message-ID: <141760.rc735799138@nixpkgs.nixlore.dev>
In-Reply-To: <141760.rc729812482@nixpkgs.nixlore.dev>
References: <141760@nixpkgs.nixlore.dev> <141760.rc729812482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141760#discussion_r735799138
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -216,6 +216,7 @@ in
>        };
>  
>        session = mkOption {
> +        type = with types; listOf attrs;

will do
