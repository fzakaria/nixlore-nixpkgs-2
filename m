From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport staging-23.05] gst_all_1.*,python3Packages.gst-python: 1.22.4 -> 1.22.5
Date: Sun, 30 Jul 2023 00:13:23 +0000
Message-ID: <245932.c1656974453@nixpkgs.nixlore.dev>
In-Reply-To: <245932@nixpkgs.nixlore.dev>
References: <245932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245932#issuecomment-1656974453
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build gst_all_1.gst-devtools gst_all_1.gst-devtools.passthru.tests gst_all_1.gst-editing-services gst_all_1.gst-editing-services.passthru.tests gst_all_1.gst-libav gst_all_1.gst-libav.passthru.tests gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-bad.passthru.tests gst_all_1.gst-plugins-base gst_all_1.gst-plugins-base.passthru.tests gst_all_1.gst-plugins-good gst_all_1.gst-plugins-good.passthru.tests gst_all_1.gst-plugins-ugly gst_all_1.gst-plugins-ugly.passthru.tests gst_all_1.gst-rtsp-server gst_all_1.gst-rtsp-server.passthru.tests gst_all_1.gst-vaapi gst_all_1.gst-vaapi.passthru.tests gst_all_1.gstreamer gst_all_1.gstreamer.passthru.tests

---

The ofborg aarch64-linux failure seems to be some transient test failure for pipewire. I couldn't get it to happen again on the community aarch64 builder, so I'm just requesting a new build from ofborg
