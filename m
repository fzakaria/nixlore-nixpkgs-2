From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer 1.18.0: Build documentation?
Date: Fri, 25 Sep 2020 16:58:32 +0000
Message-ID: <98769.c699040966@nixpkgs.nixlore.dev>
In-Reply-To: <98769@nixpkgs.nixlore.dev>
References: <98769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-699040966
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hotdoc c extension still appears as missing, for `gst-plugins-base`:

```
Program hotdoc found: YES
Program hotdoc found: YES (/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/bin/hotdoc)
Configuring gst_api_version.md using configuration
Generating Hotdoc configuration for:  allocators
Generating Hotdoc configuration for:  applib
Generating Hotdoc configuration for:  audio
Generating Hotdoc configuration for:  pbutils
Generating Hotdoc configuration for:  rtplib
Generating Hotdoc configuration for:  rtsplib
Generating Hotdoc configuration for:  sdp
Generating Hotdoc configuration for:  tag
Generating Hotdoc configuration for:  video
Generating Hotdoc configuration for:  gl
Generating Hotdoc configuration for:  gl-egl
Generating Hotdoc configuration for:  gl-x11
Generating Hotdoc configuration for:  gl-wayland

docs/meson.build:166:8: ERROR: Problem encountered: Documentation enabled but c-extension missing

A full log can be found at /build/gst-plugins-base-1.18.0/build/meson-logs/meson-log.txt
builder for '/nix/store/liwb2lv1n9rz743bccpq9hb9d2n4zym3-gst-plugins-base-1.18.0.drv' failed with exit code 1
error: build of '/nix/store/liwb2lv1n9rz743bccpq9hb9d2n4zym3-gst-plugins-base-1.18.0.drv' failed
```
