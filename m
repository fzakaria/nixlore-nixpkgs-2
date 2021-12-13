From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature request] VLC add plugin support
Date: Mon, 13 Dec 2021 16:17:59 +0000
Message-ID: <150560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150560
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
it would be nice to have plugin support for VLC.
Something like:
```
programs.vlc = {
  enable = true;
  plugins = with vlcPackages.plugins; [ vlc-bittorrent ];
};
```
For example I would like to use this plugin: https://github.com/johang/vlc-bittorrent

So the vlc module/package has to symlink or copy the plugin package to a specific plugin directory and run VLC with a environment variable pointing to the plugin path:
```
VLC_PLUGIN_PATH=/tmp/vlc/lib vlc --no-plugins-cache video.torrent
```

Regards
Jonas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150560
