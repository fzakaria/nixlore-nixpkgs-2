From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Convert Eclipse from Docbook to CommonMark
Date: Thu, 10 Dec 2020 10:37:44 +0000
Message-ID: <106532.rc540059616@nixpkgs.nixlore.dev>
In-Reply-To: <106532.patch.a0e63a3c8abe@nixpkgs.nixlore.dev>
References: <106532@nixpkgs.nixlore.dev> <106532.patch.a0e63a3c8abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106532#discussion_r540059616
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/eclipse.section.md b/doc/builders/packages/eclipse.section.md
> @@ -0,0 +1,101 @@
> [...]
> +
> +to your Nixpkgs configuration (`~/.config/nixpkgs/config.nix`) and
> +install it by running `nix-env -f '<nixpkgs>' -iA myEclipse` and
> +afterward run Eclipse as usual. It is possible to find out which plugins
> +are available for installation using `eclipseWithPlugins` by running
> +
> +```ShellSession
> +    $ nix-env -f '<nixpkgs>' -qaP -A eclipses.plugins --description

This should not be indented.
