From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sleek-grub-theme: init at unstable-2022-06-04
Date: Sun, 10 Sep 2023 14:50:50 +0000
Message-ID: <254329.rc1320783902@nixpkgs.nixlore.dev>
In-Reply-To: <254329.patch.cb5c388d491a@nixpkgs.nixlore.dev>
References: <254329@nixpkgs.nixlore.dev> <254329.patch.cb5c388d491a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254329#discussion_r1320783902
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-grub-theme/package.nix b/pkgs/by-name/sl/sleek-grub-theme/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, withBanner ? "Grub Bootloader" # use override to specify your own banner text
> +, style ? "white" # use override to specify one of "dark" / "orange" / "bigSur"
> +}:
> +stdenv.mkDerivation {
> +  pname = "sleek-grub-theme";
> +  version = "unstable-2022-06-04";

The [unstable manual](https://github.com/NixOS/nixpkgs/blob/af5f850f1aa54587dccac8a8abf814dd9f58059c/pkgs/README.md?plain=1#L334-L336) changes about this: you should prepend the latest version.

However, it has never released before, so there is no latest version.
