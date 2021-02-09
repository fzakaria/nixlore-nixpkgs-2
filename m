From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 3.7.1 -> 4.5.0, revise build plan system
Date: Tue, 09 Feb 2021 22:13:20 +0000
Message-ID: <111878.rc573284964@nixpkgs.nixlore.dev>
In-Reply-To: <111878.patch.44458a8059da@nixpkgs.nixlore.dev>
References: <111878@nixpkgs.nixlore.dev> <111878.patch.44458a8059da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111878#discussion_r573284964
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -1,31 +1,51 @@
> [...]
> +  # Or:
> +  # privateBuildPlan = {
> +  #   family = "Iosevka Custom";
> +  #   spacing = "normal";
> +  #   serifs = "sans";
> +  #
> +  #   variants = {
> +  #     design.capital-j = "serifless";

Heh, I even missed the `design.` in my local config.
