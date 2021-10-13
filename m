From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-dock: unstable-2021-07-07 -> unstable-2021-10-03
Date: Wed, 13 Oct 2021 21:22:57 +0000
Message-ID: <141511.rc728457469@nixpkgs.nixlore.dev>
In-Reply-To: <141511.patch.e2341edc1ea4@nixpkgs.nixlore.dev>
References: <141511@nixpkgs.nixlore.dev> <141511.patch.e2341edc1ea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141511#discussion_r728457469
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix b/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix
> @@ -7,14 +7,14 @@
> [...]
>    pname = "gnome-shell-extension-dash-to-dock";
> -  version = "unstable-2021-07-07";
> +  version = "unstable-2021-10-03";
>  
> -  # temporarily switched to https://github.com/micheleg/dash-to-dock/pull/1402 because upstream doesn't work with GNOME 40 yet.
> +  # temporarily switched to commit hash because GNOME 40 version is not released yet.
>    src = fetchFromGitHub {
>      owner = "ewlsh";

We should probably switch back to micheleg’s repo.
