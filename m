From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 15 Dec 2025 16:18:35 +0000
Message-ID: <225743.c3656495688@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3656495688
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you show me which cameras show up for you in firefox/chromium, and if there's multiple, which one you're selecting? Based on those log messages, it looks like you're using the V4L2 camera interface (shows up in Firefox as `ipu6` or `Intel MIPI Camera`), which might still be borked. But I'm using the libcamera device directly (shows up as `ov02e10` for me, requires `media.webrtc.camera.allow-pipewire=true` in your about:config) and that seems to be working now.
