From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g4music: init at 2.4
Date: Mon, 14 Aug 2023 09:56:46 +0000
Message-ID: <242943.r1576124335@nixpkgs.nixlore.dev>
In-Reply-To: <242943@nixpkgs.nixlore.dev>
References: <242943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242943#pullrequestreview-1576124335
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

built locally & running smoothly for me after applying the modifications above.

upstream moves fast & is on 3.2 now. seems to not actually require any modifications other than updating the hash to `sha256-BlHOYD4sOmJPNMzM5QA97Ah1N9tIat0Y6qxN6c5pmsw=`.

btw if you add `gobject-introspection` to `nativeBuildInputs` then this package supports cross compilation (e.g. `nix build '.#pkgsCross.aarch64-multiplatform.g4music'`). it's got a nice adaptive UI, seems like the type of thing that mobile nixos users might enjoy :)
