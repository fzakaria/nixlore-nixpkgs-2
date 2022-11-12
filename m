From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Sat, 12 Nov 2022 18:29:33 +0000
Message-ID: <197613.rc1020791717@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1020790693@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1020790693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1020791717
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,155 @@
> [...]
> +        '';
> +      };
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "coder";
> +        description = lib.mdDoc ''
> +          Group under which the coder service runs.

Like [this](https://github.com/NixOS/nixpkgs/blob/5f588eb4a958f1a526ed8da02d6ea1bea0047b9f/nixos/modules/services/mail/maddy.nix#L158).
