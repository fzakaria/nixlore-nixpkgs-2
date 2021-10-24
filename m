From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Sun, 24 Oct 2021 23:31:30 +0000
Message-ID: <139354.c950416633@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-950416633
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of something obnoxious, I'll just say, woo, big thanks @tfmoraes!

In that case, I further standby my take on the situation, and am in favor of merging this and @jonringer updating the mesa pr per my path suggestion to align with this PR.

(Worst case scenario, this still fix the EGL scenario and we can move the GBM allocator SO later if we really decide to for some reason)
