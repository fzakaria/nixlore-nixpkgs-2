From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Sun, 01 May 2022 21:17:29 +0000
Message-ID: <169201.c1114339105@nixpkgs.nixlore.dev>
In-Reply-To: <169201@nixpkgs.nixlore.dev>
References: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201#issuecomment-1114339105
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I tried and there was no differences.
My `gst_all_1.gstreamer` doesn't container a `lib` directory by the way (but `gst_all_1.gst-plugins-good` does).

It makes my remember than I wanted to investigate someday why `gstreamer-vaapi` was never loaded and used. I think it also needed `GST_PLUGIN_SYSTEM_PATH_1_0` to be set manually.
