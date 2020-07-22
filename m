From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg20: drop
Date: Wed, 22 Jul 2020 05:16:47 +0000
Message-ID: <93545.c662246338@nixpkgs.nixlore.dev>
In-Reply-To: <93545@nixpkgs.nixlore.dev>
References: <93545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93545#issuecomment-662246338
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails now because the patch is missing.

I can't see the patch to compare. But does https://gitlab.gnome.org/GNOME/libcryptui/-/commit/b05e301d1b264a5d8f07cb96e5edc243d99bff79.patch apply cleanly? If so, you could also `fetchPatch` that patch.
