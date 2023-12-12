From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 13:13:59 +0000
Message-ID: <232490.rc1423974732@nixpkgs.nixlore.dev>
In-Reply-To: <232490.rc1369313973@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.rc1369313973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1423974732
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmeta.nix b/nixos/modules/services/networking/netmeta.nix
> @@ -0,0 +1,229 @@
> [...]
> +      sessionSecret = "<generate and paste secret here>";
> +
> +      publicHostname = "flowmon.example.com";
> +
> +      letsencryptMode = "staging"; # change to "production" later
> +      letsencryptAccountMail = "letsencrypt@example.com";
> +    } // cfg.settings;
> +  };

Same here - The cue expressions do not evaluate without this. We specify example values to make the cue expression evaluate.
