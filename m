From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: fall back to tesseract OCR mode 12
Date: Sun, 13 Dec 2026 23:11:51 +0000
Message-ID: <573053.c7682337542@nixpkgs.nixlore.dev>
In-Reply-To: <573053@nixpkgs.nixlore.dev>
References: <573053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573053#issuecomment-7682337542
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume nixpkgs is not a proper place

I guess having a random testdata repo (don't see any reason against having it in this org even) that we load via fetchFromGitHub is good enough + using nix-update to update the thing when necessary.

---

Anyways cc tesseract maintainers @erikarvstedt @PatrickDaG : as outlined in https://github.com/NixOS/nixpkgs/pull/573053#issuecomment-7088476403 and later we're trying to figure out what a sensible pcm configuration for the test-driver could look like and whether we actually need the code to try multiple of those.
Perhaps you have some more insight into the software to share your thoughts on this?
