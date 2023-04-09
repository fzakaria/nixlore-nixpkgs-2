From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: Fix invalid hash for aarch64-linux package
Date: Sun, 09 Apr 2023 16:47:14 +0000
Message-ID: <225433.c1501168166@nixpkgs.nixlore.dev>
In-Reply-To: <225433@nixpkgs.nixlore.dev>
References: <225433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225433#issuecomment-1501168166
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, good call.
I somehow confused the force push with targeting `master` O.o

---

Edit, to not trigger more notifications:
> master-branch already has newer version 1.1.3 of the firecracker, and in that the aarch64-linux package works.

oh.
1.1.2 -> 1.1.3 seems to be a simple non-breaking bug fix release.
Why don't we just backport 1.1.3 instead? :) @mikatammi 
https://github.com/firecracker-microvm/firecracker/releases/tag/v1.1.3
