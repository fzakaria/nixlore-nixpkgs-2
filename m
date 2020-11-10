From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulseaudio: add hsphfpd support
Date: Tue, 10 Nov 2020 21:39:52 +0000
Message-ID: <103225.c724982915@nixpkgs.nixlore.dev>
In-Reply-To: <103225@nixpkgs.nixlore.dev>
References: <103225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103225#issuecomment-724982915
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar `pulseaudio-modules-bt` doesn't work in the pulseaudio version of this PR because the A2DP codec subsystem of pulseaudio has been significantly changed.  Eventually, all the codec support that's now in `pulseaudio-modules-bt` should probably be included in pulseaudio itself.
