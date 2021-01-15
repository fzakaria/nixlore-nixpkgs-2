From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 15 Jan 2021 10:32:28 +0000
Message-ID: <109393.rc558215961@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc557812493@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc557812493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r558215961
X-GitHub-Login: attila-lendvai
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

i'll read through that RFC. meanwhile, it would help me a lot if you could point me to an example nix file that is done based on best practices, so that i can mimic what's there.

i was mimicing the bitcoin nix file when i was putting together this one.

i'm new to nix.
