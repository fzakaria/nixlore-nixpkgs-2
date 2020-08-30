From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 12:43:59 +0000
Message-ID: <95854.rc479765345@nixpkgs.nixlore.dev>
In-Reply-To: <95854.rc479765039@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.rc479765039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r479765345
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,193 @@
> [...]
> +            default = {};
> +            description = "Configuration for the database";
> +            type = submodule {
> +              freeformType = unspecified;
> +
> +              options = {
> +                engine = mkOption {
> +                  type = str;

I considered it, but I'd rather not duplicate things the checking will catch anyway, to reduce the amount of work to keep up with upstream.
