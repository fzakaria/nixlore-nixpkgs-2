From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.synergy: init at 0.5.1
Date: Thu, 22 Jul 2021 20:41:29 +0000
Message-ID: <131131.rc675148122@nixpkgs.nixlore.dev>
In-Reply-To: <131131.patch.4ebfdf3b88d0@nixpkgs.nixlore.dev>
References: <131131@nixpkgs.nixlore.dev> <131131.patch.4ebfdf3b88d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131131#discussion_r675148122
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/synergy/default.nix b/pkgs/development/python-modules/synergy/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A Python library for calculating, analyzing, and visualizing drug combination synergy";
> +    # Upstream readme asks for this to be cited.
> +    longDescription = ''
> +      Wooten, David J, and Albert, Réka. synergy - A Python library for calculating, analyzing, and visualizing drug combination synergy.
> +      (2020) Bioinformatics. https://doi.org/10.1093/bioinformatics/btaa826
> +    '';

Citations are usually for publications. The users are using the module. Nixpkgs is simply providing it. Thus `longDescription` should not be use for the citation. This should a task the users have to take care.
