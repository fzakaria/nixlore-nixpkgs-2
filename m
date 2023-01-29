From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Sun, 29 Jan 2023 12:31:14 +0000
Message-ID: <213256.rc1089948029@nixpkgs.nixlore.dev>
In-Reply-To: <213256.rc1089919794@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.rc1089919794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1089948029
X-GitHub-Login: pennae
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

i think we like this one better. that has a nice visual clue that a long option is a long option, not a collection of short options.
