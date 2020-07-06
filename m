From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: Support files directly under /nix/store
Date: Mon, 06 Jul 2020 05:03:46 +0000
Message-ID: <92255.c654015858@nixpkgs.nixlore.dev>
In-Reply-To: <92255@nixpkgs.nixlore.dev>
References: <92255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92255#issuecomment-654015858
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the test you could run `nix-store --verify --check-contents` (with `buildLayeredImageWithNixDb`).

Thank you @roberth , this was a great idea. It already uncovered one more issue regarding the handling of the hardlinks, so this PR now also fixes that.

Do you prefer separate commits or should I squash them together?
