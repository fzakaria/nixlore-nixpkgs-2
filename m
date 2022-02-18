From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comixcursors: init at 0.9.2
Date: Fri, 18 Feb 2022 16:33:38 +0000
Message-ID: <160069.rc810159716@nixpkgs.nixlore.dev>
In-Reply-To: <160069.patch.c2ea196a53f8@nixpkgs.nixlore.dev>
References: <160069@nixpkgs.nixlore.dev> <160069.patch.c2ea196a53f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160069#discussion_r810159716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/comixcursors/default.nix b/pkgs/data/icons/comixcursors/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +      There are many (${toString ((length outputs) - 1)}) variants of color,
> +      opacity, edge thickness, and right- or left-handedness, for this cursor
> +      theme.  This package's derivation has an output for each of these
> +      variants, named following the upstream convention, and the attribute for
> +      an output must be used to install a variant.  E.g.:
> +      <programlisting language="nix">
> +      environment.systemPackages = [
> +        ${pname}.Blue

Please replace pname with the real string. This makes reading and updating the source text unecessary hard.
