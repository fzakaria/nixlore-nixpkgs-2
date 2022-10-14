From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus Audio/Video Properties: Your GStreamer installation is missing a plug-in.
Date: Fri, 14 Oct 2022 08:46:45 +0000
Message-ID: <195936.c1278690376@nixpkgs.nixlore.dev>
In-Reply-To: <195936@nixpkgs.nixlore.dev>
References: <195936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195936#issuecomment-1278690376
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related output from console:
```
(org.gnome.Nautilus:5262): TotemPropertiesPage-WARNING **: 16:39:44.631: Couldn't get information about 'file:///home/yes/Music/429211_8_bit_Impression.mp3': Your GStreamer installation is missing a plug-in.
```

Tried removing `pkgs.gnome.totem` from `environment.gnome.excludePackages`, but the issue persists. I've also set `environment.sessionVariables.GST_PLUGIN_PATH_1_0 = ["${pkgs.gst_all_1.gst-vaapi}/lib/gstreamer-1.0"];` in my NixOS configuration. Not sure whether it is related.
