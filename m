From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: Support files directly under /nix/store
Date: Sat, 04 Jul 2020 15:22:45 +0000
Message-ID: <92255.c653778638@nixpkgs.nixlore.dev>
In-Reply-To: <92255@nixpkgs.nixlore.dev>
References: <92255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92255#issuecomment-653778638
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks alright. `rglob` appears to include dotfiles as well, so that's good.
For the test you could run `nix-store --verify --check-contents` (with `buildLayeredImageWithNixDb`). That should catch all tarball issues.
