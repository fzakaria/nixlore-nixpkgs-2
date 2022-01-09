From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sun, 09 Jan 2022 02:34:04 +0000
Message-ID: <153038.rc780727334@nixpkgs.nixlore.dev>
In-Reply-To: <153038.patch.fe20f479e9a6@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.patch.fe20f479e9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r780727334
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -124,3 +124,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - `fetchFromSourcehut` now allows fetching repositories recursively
>    using `fetchgit` or `fetchhg` if the argument `fetchSubmodules`
>    is set to `true`.
> +
> +- The option `services.thelounge.plugins` has been added to allow installing plugins for The Lounge.

Discoverability of these new plugins is a concern and might need clarification here as well.
