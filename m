From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome builtin screenshot tries to write a file with null filename
Date: Mon, 03 Aug 2020 02:47:33 +0000
Message-ID: <94130.c667774663@nixpkgs.nixlore.dev>
In-Reply-To: <94130@nixpkgs.nixlore.dev>
References: <94130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94130#issuecomment-667774663
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure
```env | grep XDG 
XDG_MENU_PREFIX=gnome-
XDG_SESSION_TYPE=wayland
XDG_DATA_DIRS=/nix/store/fa7lzcas3afijd05xr70qrfz0zdx0sai-tilix-unstable-2019-10-02/share:/nix/store/2j0gwa4wrjah1mvj34xsz8n409n8y8ia-gtk+3-3.24.21/share/gsettings-schemas/gtk+3-3.24.21:/nix/store/3f6s71lj0l8hlv436f46pwhif1pqz218-gsettings-desktop-schemas-3.36.1/share/gsettings-schemas/gsettings-desktop-schemas-3.36.1:/nix/store/fa7lzcas3afijd05xr70qrfz0zdx0sai-tilix-unstable-2019-10-02/share/gsettings-schemas/tilix-unstable-2019-10-02:/nix/store/49pc2388cjmnnh08d807z5hn57b65zgr-gnome-mimeapps/share:/home/mog/.nix-profile/share:/etc/profiles/per-user/mog/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/nix/store/i31ns7zfw22l3kg4a0jyv8a9jw5yw3hc-gnome-shell-3.36.4/share/gsettings-schemas/gnome-shell-3.36.4:/nix/store/sv8z4xnnckxgq7a80i2k14m2dp3flaya-gnome-shell-extensions-3.36.2/share/gsettings-schemas/gnome-shell-extensions-3.36.2:/nix/store/0ish2mvjg2fxihlayxvpha96g4kmhmi2-gnome-session-3.36.0/share:/nix/store/3f6s71lj0l8hlv436f46pwhif1pqz218-gsettings-desktop-schemas-3.36.1/share/gsettings-schemas/gsettings-desktop-schemas-3.36.1:/nix/store/3f6s71lj0l8hlv436f46pwhif1pqz218-gsettings-desktop-schemas-3.36.1/share/gsettings-schemas/gsettings-desktop-schemas-3.36.1:/nix/store/2j0gwa4wrjah1mvj34xsz8n409n8y8ia-gtk+3-3.24.21/share/gsettings-schemas/gtk+3-3.24.21:/nix/store/2j0gwa4wrjah1mvj34xsz8n409n8y8ia-gtk+3-3.24.21/share/gsettings-schemas/gtk+3-3.24.21:/nix/store/a3v41bm3q6q16smvl170vsiphkc81xl0-gnome-settings-daemon-3.36.1/share/gsettings-schemas/gnome-settings-daemon-3.36.1:/nix/store/a3v41bm3q6q16smvl170vsiphkc81xl0-gnome-settings-daemon-3.36.1/share/gsettings-schemas/gnome-settings-daemon-3.36.1:/nix/store/0ish2mvjg2fxihlayxvpha96g4kmhmi2-gnome-session-3.36.0/share/gsettings-schemas/gnome-session-3.36.0:/nix/store/0ish2mvjg2fxihlayxvpha96g4kmhmi2-gnome-session-3.36.0/share/gsettings-schemas/gnome-session-3.36.0:/nix/store/i31ns7zfw22l3kg4a0jyv8a9jw5yw3hc-gnome-shell-3.36.4/share:/nix/store/0ish2mvjg2fxihlayxvpha96g4kmhmi2-gnome-session-3.36.0/share:/nix/store/3f6s71lj0l8hlv436f46pwhif1pqz218-gsettings-desktop-schemas-3.36.1/share/gsettings-schemas/gsettings-desktop-schemas-3.36.1:/nix/store/3f6s71lj0l8hlv436f46pwhif1pqz218-gsettings-desktop-schemas-3.36.1/share/gsettings-schemas/gsettings-desktop-schemas-3.36.1:/nix/store/2j0gwa4wrjah1mvj34xsz8n409n8y8ia-gtk+3-3.24.21/share/gsettings-schemas/gtk+3-3.24.21:/nix/store/2j0gwa4wrjah1mvj34xsz8n409n8y8ia-gtk+3-3.24.21/share/gsettings-schemas/gtk+3-3.24.21:/nix/store/a3v41bm3q6q16smvl170vsiphkc81xl0-gnome-settings-daemon-3.36.1/share/gsettings-schemas/gnome-settings-daemon-3.36.1:/nix/store/a3v41bm3q6q16smvl170vsiphkc81xl0-gnome-settings-daemon-3.36.1/share/gsettings-schemas/gnome-settings-daemon-3.36.1:/nix/store/0ish2mvjg2fxihlayxvpha96g4kmhmi2-gnome-session-3.36.0/share/gsettings-schemas/gnome-session-3.36.0:/nix/store/0ish2mvjg2fxihlayxvpha96g4kmhmi2-gnome-session-3.36.0/share/gsettings-schemas/gnome-session-3.36.0:/nix/store/i31ns7zfw22l3kg4a0jyv8a9jw5yw3hc-gnome-shell-3.36.4/share
XDG_SESSION_DESKTOP=gnome
XDG_SESSION_CLASS=user
XDG_CURRENT_DESKTOP=GNOME
XDG_DESKTOP_PORTAL_DIR=/nix/store/9682kqb28r7z8qkpll1dwsqqhxc49n6k-xdg-portals/share/xdg-desktop-portal/portals
XDG_RUNTIME_DIR=/run/user/1000
XDG_CONFIG_DIRS=/etc/xdg:/home/mog/.nix-profile/etc/xdg:/etc/profiles/per-user/mog/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg:/nix/store/a3v41bm3q6q16smvl170vsiphkc81xl0-gnome-settings-daemon-3.36.1/etc/xdg:/nix/store/a3v41bm3q6q16smvl170vsiphkc81xl0-gnome-settings-daemon-3.36.1/etc/xdg
```

```
     xdg.userDirs = {
       enable = true;
       desktop = "\$HOME";
       documents = "\$HOME/sync/docs";
       download = "\$HOME/downloads";
       templates = "\$HOME/sync/global";
       publicShare = "\$HOME/public";
       music = "\$HOME/sync/global/music";
       pictures = "\$HOME/sync/Camera";
       videos = "\$HOME/sync/towatch";
     };
```
is my home-manager config side as well
