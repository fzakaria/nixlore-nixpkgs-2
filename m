From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exegol: init at 4.3.1
Date: Wed, 18 Oct 2023 11:28:08 +0000
Message-ID: <259785.rc1363706223@nixpkgs.nixlore.dev>
In-Reply-To: <259785.patch.d42c54bbb73b@nixpkgs.nixlore.dev>
References: <259785@nixpkgs.nixlore.dev> <259785.patch.d42c54bbb73b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259785#discussion_r1363706223
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      the best solution to deploy powerful hacking environments securely,
> +      easily, professionally. Exegol fits pentesters, CTF players, bug bounty
> +      hunters, researchers, beginners and advanced users, defenders, from
> +      stylish macOS users and corporate Windows pros to UNIX-like power users.
> +    '';
> +    homepage = "https://github.com/ThePorgs/Exegol";
> +    changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${version}";
> +    license = licenses.gpl3;

gpl3 is imprecise, should be either `gpl3Only` or `gpl3Plus`
