From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add easystroke to available packages
Date: Wed, 30 Jun 2021 00:29:57 +0000
Message-ID: <128513.rc661048793@nixpkgs.nixlore.dev>
In-Reply-To: <128513.rc659908563@nixpkgs.nixlore.dev>
References: <128513@nixpkgs.nixlore.dev> <128513.rc659908563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128513#discussion_r661048793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,31 @@
> +# based on easystroke-git from Arch AUR
> +# as found on https://github.com/teu5us/easystroke-nix
> +
> +{ pkgs, ... }:
> +
> +with pkgs;

actually using with pkgs and pkgs as inputs is in packages not allowed.
