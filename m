From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Wed, 18 Aug 2021 12:11:16 +0000
Message-ID: <130380.rc691176001@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.75473c2d7002@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.75473c2d7002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r691176001
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-settings-daemon/3.38/default.nix b/pkgs/desktops/gnome/core/gnome-settings-daemon/3.38/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    "${patchPath}/64_restore_terminal_keyboard_shortcut_schema.patch"
> +    "${patchPath}/correct_logout_action.patch"
> +    "${patchPath}/ubuntu-lid-close-suspend.patch"
> +    "${patchPath}/revert-gsettings-removals.patch"
> +    "${patchPath}/revert-mediakeys-dbus-interface-drop.patch"
> +    #"${patchPath}/ubuntu_ibus_configs.patch"
> +    # https://github.com/elementary/os-patches/blob/6975d1c254cb6ab913b8e2396877203aea8eaa65/debian/patches/elementary-dpms.patch
> +    ./elementary-dpms.patch

Seems that this is no longer shipped in elementary OS, I will drop this later.
