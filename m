From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Fri, 13 Jan 2023 11:50:59 +0000
Message-ID: <210307.rc1069319523@nixpkgs.nixlore.dev>
In-Reply-To: <210307@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1069319523
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash.nix b/nixos/modules/services/misc/stash.nix
> @@ -0,0 +1,133 @@
> [...]
> +      type = types.str;
> +      default = "";
> +      description = "Needed in some cases when you use a reverse proxy.";
> +    };
> +
> +    dataDir = mkOption {
> +      type = types.path;
> +      default = "/var/stash";

this would usually be `/var/lib/stash` for a number of reasons (we'll come back to that)
