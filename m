From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: Split out "bin" and "man" outputs
Date: Sat, 05 Sep 2020 11:03:55 +0000
Message-ID: <97070.r483048239@nixpkgs.nixlore.dev>
In-Reply-To: <97070@nixpkgs.nixlore.dev>
References: <97070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97070#pullrequestreview-483048239
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why patch in a shared object? As long as nothing depends on `lowdown` providing a shared object (which isn't the case in `nixpkgs` yet and I generally doubt, since It isn't the case for upstream), I don't see a reason to patch one in and to maintain the patch etc.
