From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: cleanup old throw aliases
Date: Thu, 24 Mar 2022 14:03:16 +0000
Message-ID: <165550.rc834343336@nixpkgs.nixlore.dev>
In-Reply-To: <165550.rc834062887@nixpkgs.nixlore.dev>
References: <165550@nixpkgs.nixlore.dev> <165550.rc834062887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165550#discussion_r834343336
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
> @@ -169,8 +169,6 @@ lib.makeScope pkgs.newScope (self: with self; {
>    xfce4_power_manager = xfce4-power-manager;
>    xfce4_appfinder = xfce4-appfinder;
>    xfce4_dev_tools = xfce4-dev-tools;
> -  xfce4mixer = xfce4-mixer;
> -  xfce4mixer_pulse = xfce4-mixer-pulse;

Yes, they did throw since they pointed to a throw alias
