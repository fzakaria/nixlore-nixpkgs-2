From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 15 Jan 2021 13:15:06 +0000
Message-ID: <109393.rc558298514@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc557812493@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc557812493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r558298514
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -0,0 +1,166 @@
> [...]
> +        defaultText = "pkgs.bee";
> +        example = "pkgs.bee-unstable";
> +        description = "The package providing the bee binary for the service.";
> +      };
> +
> +      ### NOTE let's call the nix variables the same as bee calls them
> +
> +      config = mkOption {

> i'm new to nix.

Exciting! In that case I'll try to find some time later today to go through my comments in **way** more detail. Thanks for taking an interest in NixOS!
