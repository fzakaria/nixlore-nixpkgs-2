From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: 0.57.1 -> 0.59.2, gst-plugins-base 1.18.4 -> 1.18.5
Date: Fri, 05 Nov 2021 18:17:22 +0000
Message-ID: <140545.c962114628@nixpkgs.nixlore.dev>
In-Reply-To: <140545@nixpkgs.nixlore.dev>
References: <140545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140545#issuecomment-962114628
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the meson patches need to be updated to work with meson 0.60.1. I should be able to have those done today. I'll create a new PR for meson 0.60.1 and close this one.

I am/was planning to wait until after the 20.11 release (or at least Nov 12 when staging is open again) before requesting another review since we are now already in ZHF. Since the only broken package to my knowledge without this update is the latest wlroots I doubt there's any reason to force this into 20.11.
