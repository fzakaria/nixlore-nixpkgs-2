From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Thu, 29 Sep 2022 16:59:17 +0000
Message-ID: <191231.rc983802730@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc982799031@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc982799031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r983802730
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/birdsitelive.nix b/nixos/modules/services/networking/birdsitelive.nix
> @@ -0,0 +1,442 @@
> [...]
> +                Type = mkOption {
> +                  type = types.str;
> +                  default = "postgres";
> +                  visible = false;
> +                  description = mdDoc "Database type.";
> +                };
> +
> +                Host = mkOption {

These should be freeform settings.
