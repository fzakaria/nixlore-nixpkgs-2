From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix impurities for Zig compiler and Zig outputs
Date: Sat, 04 Feb 2023 11:35:28 +0000
Message-ID: <214440.c1416729447@nixpkgs.nixlore.dev>
In-Reply-To: <214440@nixpkgs.nixlore.dev>
References: <214440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214440#issuecomment-1416729447
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am against the `.patch` file because it unconditionally changes the source code, effectively making it a fork. Yes, I am purist about the purity, but it should be reached by other means like config/build flags, env vars or stuff like that.

I believe the upstream developers (hello andrewrk :)) can provide such tooling.
