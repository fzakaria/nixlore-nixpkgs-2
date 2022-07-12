From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Tue, 12 Jul 2022 14:06:24 +0000
Message-ID: <179962.rc919017192@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc919014102@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc919014102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r919017192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -87,6 +98,10 @@ let
>        ./patches/hardcode-pgxs-path.patch
>        ./patches/specify_pkglibdir_at_runtime.patch
>        ./patches/findstring.patch
> +
> +      # Remove references to output paths from configure flags
> +      # recorded in the software.
> +      ./patches/remove-refs-from-configure-flags.patch

That sounds like more work that would be even more error-prone.
