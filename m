From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plots: init at 0.8.5
Date: Fri, 21 Jul 2023 12:58:00 +0000
Message-ID: <244647.rc1270647958@nixpkgs.nixlore.dev>
In-Reply-To: <244647.rc1270564914@nixpkgs.nixlore.dev>
References: <244647@nixpkgs.nixlore.dev> <244647.rc1270564914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244647#discussion_r1270647958
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plots/default.nix b/pkgs/applications/misc/plots/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    for lang_dir in help/*; do
> +      lang=$(basename "$lang_dir")
> +      install -D -t $out/share/help/$lang/plots/ $lang_dir/*
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "Plots is a graph plotting app for GNOME written on python.";

Fixed, thank you
