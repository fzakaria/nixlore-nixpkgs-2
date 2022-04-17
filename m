From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/desktop-manager/none: add option to run XDG autostart files
Date: Sun, 17 Apr 2022 22:15:46 +0000
Message-ID: <127367.rc851809890@nixpkgs.nixlore.dev>
In-Reply-To: <127367.patch.d67d4ee6a197@nixpkgs.nixlore.dev>
References: <127367@nixpkgs.nixlore.dev> <127367.patch.d67d4ee6a197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127367#discussion_r851809890
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -656,6 +656,17 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
>  
> +- The option
> +  [services.xserver.desktopManager.runXdgAutostartIfNone](#opt-services.xserver.desktopManager.runXdgAutostartIfNone)
> +  was added in order to automatically run XDG autostart files for sessions without a desktop manager.
> +  This replaces helpers like the `dex` package.
> +
> +- When setting [i18n.inputMethod.enabled](#opt-i18n.inputMethod.enabled) to `fcitx5`,
> +  it no longer creates coresponding systemd user services.

```suggestion
  it no longer creates corresponding systemd user services.
```
