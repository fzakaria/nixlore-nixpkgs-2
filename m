From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packet Tracer 8 does not launch on sway (nixos-22.05)
Date: Thu, 08 Sep 2022 12:34:21 +0000
Message-ID: <190314.c1240657091@nixpkgs.nixlore.dev>
In-Reply-To: <190314@nixpkgs.nixlore.dev>
References: <190314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190314#issuecomment-1240657091
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its probably a missing Wayland library in the buildInputs

The problem is which Wayland library

Qt software is very tricky sometimes

Em qui., 8 de set. de 2022 08:42, Rémy Grünblatt ***@***.***>
escreveu:

> Describe the bug
>
> When I launch packettracer8, packaged in nixos, this is what I get:
>
> [nix-shell:~]$ packettracer8
> Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
>
> Available platform plugins are: linuxfb, xcb.
>
> [nix-shell:~]$
>
> Steps To Reproduce
>
> Steps to reproduce the behavior:
>
>    1. Use sway
>    2. Launch packet tracer
>
> Expected behavior
>
> Packet tracer launching.
> Notify maintainers
>
> @lucasew <https://github.com/lucasew>
> Metadata
>
> Please run nix-shell -p nix-info --run "nix-info -m" and paste the result.
>
> $ nix-shell -p nix-info --run "nix-info -m" - system: `"x86_64-linux"` - host os: `Linux 5.15.64, NixOS, 22.05 (Quokka), 22.05.2889.67e45078141` - multi-user?: `yes` - sandbox: `yes` - version: `nix-env (Nix) 2.9.1` - channels(root): `"nixos-22.05"` - channels(remy): `""` - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/190314>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ADXXO6D47PTXYW7V7LEXU3TV5HGJ3ANCNFSM6AAAAAAQHU4YBQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
