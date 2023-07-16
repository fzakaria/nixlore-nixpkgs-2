From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Sun, 16 Jul 2023 12:09:34 +0000
Message-ID: <243533.rc1264672020@nixpkgs.nixlore.dev>
In-Reply-To: <243533.patch.fe3b9fd75f71@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev> <243533.patch.fe3b9fd75f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#discussion_r1264672020
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -17,6 +17,13 @@
> [...]
>  , libxcrypt-legacy
> +, coreutils
> +, gnugrep
> +, which
> +, git
> +, libsecret
> +, e2fsprogs
> +, libnotify

Is this still needed, now that the other wrapper has been removed?
