From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Sat, 01 Oct 2022 19:19:33 +0000
Message-ID: <191231.rc985135271@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc982799031@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc982799031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r985135271
X-GitHub-Login: SuperSandro2000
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

freeform settings usually only list the most important settings and leave the less common used ones out but indeed in freeform they should be uppercase.
