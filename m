From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Wed, 08 Jun 2022 13:36:04 +0000
Message-ID: <162808.rc892383106@nixpkgs.nixlore.dev>
In-Reply-To: <162808.rc889529349@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.rc889529349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r892383106
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
> @@ -0,0 +1,100 @@
> [...]
> +    /* maybe one day....
> +      domains = lib.mkOption {
> +      description = "Domains for which mail should be handled by Schleuder.";
> +      type = lib.types.listOf lib.types.str;
> +      default = [];
> +      example = ["securelists.example.com"];
> +      };
> +    */

See https://schleuder.org/schleuder/docs/server-admins.html#configuration -- dedicating an entire domain to schleuder is suggested. This isn't appropriate for the use case currently tested, where users and secure lists coexist on the same domain.
