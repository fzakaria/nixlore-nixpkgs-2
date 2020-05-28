From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: "Obsidian" knowledge management tool
Date: Thu, 28 May 2020 08:25:12 +0000
Message-ID: <89089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89089
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* homepage URL: https://obsidian.md/

![image](https://user-images.githubusercontent.com/47436522/83117479-687d3f80-a0cd-11ea-9f91-6d24cee72287.png)
(from website)

I tried 
`nix-shell -I nixpkgs=channel:nixos-unstable -p appimage-run -v` with

```
$ appimage-run Obsidian-0.6.4.AppImage 
rahash2: Cannot open '-j'
parse error: Invalid numeric literal at line 1, column 74
sha256 = "";
Obsidian-0.6.4.AppImage installed in /home/paprika/.cache/appimage-run/
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
Loading main app package /home/paprika/.cache/appimage-run/resources/obsidian.asar
(electron) The default value of app.allowRendererProcessReuse is deprecated, it is currently "false".  It will change to be "true" in Electron 9.  For more information please check https://github.com/electron/electron/issues/18397

(obsidian:13118): GLib-GIO-ERROR **: 10:22:25.701: No GSettings schemas are installed on the system
^C
```

The gsettings error comes up (and hangs the program) when trying to open the file browser dialog. I don't remember the cause off the top of my head, but its common GIO stuff.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89089
