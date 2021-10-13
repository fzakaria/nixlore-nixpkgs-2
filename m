From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-dock: unstable-2021-07-07 -> unstable-2021-10-03
Date: Wed, 13 Oct 2021 21:23:19 +0000
Message-ID: <141511.rc728457643@nixpkgs.nixlore.dev>
In-Reply-To: <141511.patch.e2341edc1ea4@nixpkgs.nixlore.dev>
References: <141511@nixpkgs.nixlore.dev> <141511.patch.e2341edc1ea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141511#discussion_r728457643
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix b/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix
> @@ -7,14 +7,14 @@
> [...]
> -  # temporarily switched to https://github.com/micheleg/dash-to-dock/pull/1402 because upstream doesn't work with GNOME 40 yet.
> +  # temporarily switched to commit hash because GNOME 40 version is not released yet.
>    src = fetchFromGitHub {
>      owner = "ewlsh";
>      repo = "dash-to-dock";
> -    rev = "e4beec847181e4163b0a99ceaef4c4582cc8ae4c";
> -    hash = "sha256-7UVnLXH7COnIbqxbt3CCscuu1YyPH6ax5DlKdaHCT/0=";
> +    rev = "af1328f528044595898a40f90c7fc8ae29a3c6c3";

Why not the latest commit: https://github.com/micheleg/dash-to-dock/commit/9605dd69fe86d4f92416299c3f62605e75827dd3
