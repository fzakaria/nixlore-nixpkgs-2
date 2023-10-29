From: "0b11stan" <0b11stan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exegol: init at 4.3.1
Date: Sun, 29 Oct 2023 18:28:42 +0000
Message-ID: <259785.rc1375491311@nixpkgs.nixlore.dev>
In-Reply-To: <259785.rc1363706223@nixpkgs.nixlore.dev>
References: <259785@nixpkgs.nixlore.dev> <259785.rc1363706223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259785#discussion_r1375491311
X-GitHub-Login: 0b11stan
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

Alright, I understand now thanks.
I asked Exegol maintainers, we're going for gpl3Only.
