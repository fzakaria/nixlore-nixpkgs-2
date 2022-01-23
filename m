From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nordzy-icon-theme: init at unstable-2021-12-14
Date: Sun, 23 Jan 2022 16:02:07 +0000
Message-ID: <150488.rc790296449@nixpkgs.nixlore.dev>
In-Reply-To: <150488.rc785439558@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev> <150488.rc785439558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488#discussion_r790296449
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
> @@ -0,0 +1,56 @@
> +{ stdenvNoCC
> +, fetchFromGitHub
> +, lib
> +, gtk3
> +, nordzy-theme-name ? "Nordzy"

I think it is useful to set the name, which is also the functionality from the upstream. I just thought it would be easiest to use with an argument.
