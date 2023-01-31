From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Tue, 31 Jan 2023 10:31:52 +0000
Message-ID: <213256.rc1091736857@nixpkgs.nixlore.dev>
In-Reply-To: <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.patch.0b5bde379b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1091736857
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/nixos-enter.8 b/nixos/doc/manual/manpages/nixos-enter.8
> @@ -0,0 +1,76 @@
> [...]
> +.Op Fl -help
> +.Op Fl - Ar arguments ...
> +.
> +.
> +.
> +.Sh DESCRIPTION
> +This command runs a command in a NixOS chroot environment, that is, in a filesystem hierarchy previously prepared using
> +.Nm Ns .

The self reference seems odd, shouldn't it be `.Xr nixos-install 8`?
