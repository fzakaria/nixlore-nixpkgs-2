From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HandBrake: missing GStreamer dependency library when previewing an encode
Date: Wed, 28 Feb 2024 20:56:06 +0000
Message-ID: <191934.c1969903203@nixpkgs.nixlore.dev>
In-Reply-To: <191934@nixpkgs.nixlore.dev>
References: <191934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191934#issuecomment-1969903203
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it'd be that hard to fix, it's just missing a declared dependency IMHO, such as [gst_all_1.gstreamer](https://search.nixos.org/packages?channel=23.11&show=gst_all_1.gstreamer&from=0&size=50&sort=relevance&type=packages&query=gstreamer) or perhaps [gst_all_1.gst-libav](https://search.nixos.org/packages?channel=23.11&show=gst_all_1.gst-libav&from=0&size=50&sort=relevance&type=packages&query=gstreamer) or both. Had I the time, I'd make an attempt at this
