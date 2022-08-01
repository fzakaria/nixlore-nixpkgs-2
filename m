From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-gstreamer: 0.3.3 -> 0.3.4
Date: Mon, 01 Aug 2022 23:37:52 +0000
Message-ID: <184651.c1201843326@nixpkgs.nixlore.dev>
In-Reply-To: <184651@nixpkgs.nixlore.dev>
References: <184651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184651#issuecomment-1201843326
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![screenshot](https://user-images.githubusercontent.com/1368952/182262482-4235e568-f062-4e75-85b7-e5f12f5253ff.png)
This is gonna need a little more tweaking, since this plugin requires `GST_PLUGIN_SYSTEM_PATH_1_0` envvar with at least `gst_all_1.gstreamer` and `gst_all_1.gst-vaapi` to give us a proper result.
