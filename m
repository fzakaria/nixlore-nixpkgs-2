From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.9.0 -> 0.9.1
Date: Mon, 29 May 2023 18:18:33 +0000
Message-ID: <234799.rc1209497947@nixpkgs.nixlore.dev>
In-Reply-To: <234799.patch.70f9da69a53f@nixpkgs.nixlore.dev>
References: <234799@nixpkgs.nixlore.dev> <234799.patch.70f9da69a53f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234799#discussion_r1209497947
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -37,28 +37,20 @@ let
> [...]
>        # introduce a system-wide rplugin.vim in addition to the user one
>        # necessary so that nix can handle `UpdateRemotePlugins` for the plugins
>        # it installs. See https://github.com/neovim/neovim/issues/9413.
>        ./system_rplugin_manifest.patch
> -
> -      # fix bug with the gsub directive
> -      # https://github.com/neovim/neovim/pull/23015
> -      (fetchpatch {

this should be removed from the lambda parameters as well
