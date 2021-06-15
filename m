From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Tue, 15 Jun 2021 00:59:19 +0000
Message-ID: <126531.rc651372472@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.08ea63831aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r651372472
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,235 @@
> [...]
> +          description = "SMTP host port.";
> +        };
> +        username = mkOption {
> +          type = types.str;
> +          default = "";
> +          description = "SMTP username.";
> +        };
> +        password = mkOption {

See previous `password` comment.
