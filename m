From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 13 Jun 2023 18:19:05 +0000
Message-ID: <231951.c1589811853@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1589811853
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't the question about reimporting nixpkgs at least for x86_64 Linux
orthogonal from aarch64 ?

But yes, I agree. I will check for AArch64 and I will report.

Le mar. 13 juin 2023 à 19:27, Alyssa Ross ***@***.***> a
écrit :

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/tools/system/lanzaboote/tool.nix
> <https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1228469767>:
>
> > @@ -0,0 +1,67 @@
> +{ systemd
> +, makeWrapper
> +, stdenv
> +, binutils-unwrapped
> +, sbsigntool
> +, rustPlatform
> +, fetchFromGitHub
> +, lib
> +}:
> +let
> +  uefiPkgs = import ../../../../. {
>
> I really don't want to set even more of a precedent that re-importing
> Nixpkgs like this is okay. (I would have objected to the
> rust-hypervisor-firmware change if I'd noticed it in time.) We need a
> consensus on how to handle UEFI. There are still open questions that are
> waiting for an answer from you — does building for Windows even work for
> aarch64 UEFI, for example? @amjoseph-nixpkgs
> <https://github.com/amjoseph-nixpkgs> had a convincing sounding opinion
> that it would not.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1228469767>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRDVREW5SVHCBNDUNQ3XLCPHRANCNFSM6AAAAAAYBODJ3U>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
