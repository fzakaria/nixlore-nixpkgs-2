From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Tue, 31 Jan 2023 11:57:09 +0000
Message-ID: <213256.rc1091824895@nixpkgs.nixlore.dev>
In-Reply-To: <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1091824895
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/nixos-rebuild.8 b/nixos/doc/manual/manpages/nixos-rebuild.8
> @@ -0,0 +1,454 @@
> [...]
> +.It Cm build
> +Build the new configuration, but neither activate it nor add it to the
> +GRUB boot menu. It leaves a symlink named
> +.Pa result
> +in the current directory, which points to the output of the top-level
> +.Dq system
> +derivation. This is essentially the same as doing
> +.Bd -literal -offset indent

Maybe `Dl`.
