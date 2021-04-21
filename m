From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 247.6 -> 248
Date: Wed, 21 Apr 2021 16:32:32 +0000
Message-ID: <119790.rc617706721@nixpkgs.nixlore.dev>
In-Reply-To: <119790.patch.aa1eaeb674fd@nixpkgs.nixlore.dev>
References: <119790@nixpkgs.nixlore.dev> <119790.patch.aa1eaeb674fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119790#discussion_r617706721
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -215,6 +214,13 @@ stdenv.mkDerivation {
> [...]
>          { name = "libpcre2-8.so.0"; pkg = pcre2; }
> +
> +        # unclear
> +        { name = "libfido2.so.1"; pkg = null; }
> +        { name = "libfido2.so.1"; pkg = null; }
> +        { name = "libtss2-esys.so.0"; pkg = null; }
> +        { name = "libtss2-rc.so.0"; pkg = null; }
> +        { name = "libtss2-mu.so.0"; pkg = null; }

@arianvp I assume you experimented with all the FIDO and TPM stuff. I assume that's useful to have, at least in the non-minimal version of systemd?
