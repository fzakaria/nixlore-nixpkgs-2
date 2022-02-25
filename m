From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pugixml: 1.12 -> 1.12.1
Date: Fri, 25 Feb 2022 00:15:42 +0000
Message-ID: <160787.r893144128@nixpkgs.nixlore.dev>
In-Reply-To: <160787@nixpkgs.nixlore.dev>
References: <160787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160787#pullrequestreview-893144128
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On x64 NixOS:

```session
1 package marked as broken and skipped:
photoflow

4 packages failed to build:
appleseed osl python310Packages.appleseed python39Packages.bpycv

28 packages built:
PlistCpp adriconf blender darktable filezilla gerbera gnomeExtensions.x11-gestures gnss-sdr kiwix kodi-wayland kodiPackages.pvr-iptvsimple mkvtoolnix mkvtoolnix-cli mpvScripts.convert mspds mudlet pantheon.elementary-greeter pantheon.switchboard-plug-mouse-touchpad pantheon.switchboard-with-plugs pantheon.touchegg pantheon.wingpanel-applications-menu pantheon.wingpanel-with-indicators poedit pugixml rpcs3 touchegg waylandpp xib2nib
```

Failures are already there on Hydra.
Minimal changelog.

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
