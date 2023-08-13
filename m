From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst123: init at 0.4.1
Date: Sun, 13 Aug 2023 17:15:16 +0000
Message-ID: <248105.rc1292828124@nixpkgs.nixlore.dev>
In-Reply-To: <248105.rc1292685985@nixpkgs.nixlore.dev>
References: <248105@nixpkgs.nixlore.dev> <248105.rc1292685985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248105#discussion_r1292828124
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gst123/default.nix b/pkgs/applications/audio/gst123/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, pkg-config
> +, wrapGAppsHook
> +, gst_all_1
> +, gtk3
> +, ncurses
> +}:
> +
> +stdenv.mkDerivation rec {

I've spent my time writing the explanation why this pattern should be used, with links. I tried to be complete so the new contributor is aware of what to do. Please, give them a chance to read and understand the reasoning behind this and come back if necessary. IMHO, I don't think that spotting each line where it should be changed is useful.

I have many PRS where first contributors are doing it correctly:
- https://github.com/NixOS/nixpkgs/pull/247286
- https://github.com/NixOS/nixpkgs/pull/246317
- https://github.com/NixOS/nixpkgs/pull/246161
- https://github.com/NixOS/nixpkgs/pull/246010
- https://github.com/NixOS/nixpkgs/pull/245930
- https://github.com/NixOS/nixpkgs/pull/245073
