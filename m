From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib: init flakes.nix"
Date: Sun, 15 May 2022 09:20:52 +0000
Message-ID: <173093.c1126893234@nixpkgs.nixlore.dev>
In-Reply-To: <173093@nixpkgs.nixlore.dev>
References: <173093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173093#issuecomment-1126893234
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why this has to be in nixpkgs . In the light of recent larger changes to `lib` being rejected until either an RFC about them specifically was accepted, I don't see why adding this has justification.

Since we don't have https://github.com/NixOS/rfcs/pull/82, keeping the flakes lib in a stable release would essentially declare something as stable that is not sure to be (or to stay around even).
