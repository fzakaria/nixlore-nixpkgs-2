From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Sun, 29 Jan 2023 10:08:20 +0000
Message-ID: <213256.rc1089919794@nixpkgs.nixlore.dev>
In-Reply-To: <213256.r1274142151@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.r1274142151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1089919794
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-build-vms.8 b/nixos/doc/manual/man-nixos-build-vms.8
> @@ -0,0 +1,112 @@
> [...]
> +.Nm nixos-build-vms
> +.Nd build a network of virtual machines from a network of NixOS configurations
> +.
> +.
> +.
> +.Sh SYNOPSIS
> +.Nm nixos-build-vms
> +.Op Fl -show-trace

Every time you have "Fl -" like this, you can instead write "Fl Fl", which maybe looks a bit less strange. (But I don't mind if you like it better this way.)
