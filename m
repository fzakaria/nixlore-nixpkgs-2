From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #104970: Update and rename perl.xml to perl.md
Date: Fri, 04 Dec 2020 21:56:02 +0000
Message-ID: <105175.rc536406560@nixpkgs.nixlore.dev>
In-Reply-To: <105175.patch.9d7082950b5a@nixpkgs.nixlore.dev>
References: <105175@nixpkgs.nixlore.dev> <105175.patch.9d7082950b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105175#discussion_r536406560
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
> @@ -0,0 +1,179 @@
> [...]
> +
> +```ShellSession
> +$ nix-shell -p perl perlPackages.DBFile --run ./myscript.pl
> +```
> +
> +If you are always using the script in places where `nix-shell` is available, you can embed the `nix-shell` invocation in the shebang like this:
> +
> +```ShellSession

Same here.
