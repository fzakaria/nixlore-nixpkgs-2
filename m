From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overleaf: init at 4.2 & nixos/overleaf: init
Date: Sun, 19 Feb 2023 00:06:25 +0000
Message-ID: <216889.rc1111127467@nixpkgs.nixlore.dev>
In-Reply-To: <216889.rc1111127420@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev> <216889.rc1111127420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889#discussion_r1111127467
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/overleaf.nix b/nixos/modules/services/web-apps/overleaf.nix
> @@ -0,0 +1,194 @@
> [...]
> +        "project-history"
> +        "real-time"
> +        "spelling"
> +        "track-changes"
> +        "web"
> +      ]) ++
> +      [{
> +        ferretdb = mkIf (cfg.mongoDB == "ferretdb") {

I'm doing a ferretDB module as we speak
