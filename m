From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.cargo: fix build
Date: Sat, 24 Sep 2022 13:41:27 +0000
Message-ID: <190796.r1119272315@nixpkgs.nixlore.dev>
In-Reply-To: <190796@nixpkgs.nixlore.dev>
References: <190796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190796#pullrequestreview-1119272315
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great investigation and creative solution!

Could you replicate your rationale/reasoning as a comment in the `postPatch` of `cargo.nix`?

Then add a `c.f.` in the `substituteInPlace` that the reader should go look in the cargo drv for an explanation.

Just trying to make sure we don't add more Chesterton's fences :P
