From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/desktop-manager/none: add option to run XDG autostart files
Date: Sun, 17 Apr 2022 14:23:30 +0000
Message-ID: <127367.rc851762972@nixpkgs.nixlore.dev>
In-Reply-To: <127367.rc851762694@nixpkgs.nixlore.dev>
References: <127367@nixpkgs.nixlore.dev> <127367.rc851762694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127367#discussion_r851762972
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -656,6 +656,15 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The `services.stubby` module was converted to a [settings-style](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) configuration.
>  
> +- The option `services.xserver.desktopManager.runXdgAutostartIfNone` was added in order to
> +  automatically run XDG autostart files for sessions without a desktop manager.
> +  This replaces helpers like the `dex` package.
> +
> +- When setting `i18n.inputMethod.enavled` to `fcitx5`, it no longer creates coresponding systemd user services.

Also, could you change all those literal to the link to the option? For example:

```
`i18n.inputMethod.enabled` -> [i18n.inputMethod.enabled](#opt-i18n.inputMethod.enabled)
```

This will make a link to the manual that will allow the users to click on it.
