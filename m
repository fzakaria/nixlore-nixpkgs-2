From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.15.2 -> 0.15.3-3
Date: Wed, 25 May 2022 14:05:45 +0000
Message-ID: <174485.c1137291664@nixpkgs.nixlore.dev>
In-Reply-To: <174485@nixpkgs.nixlore.dev>
References: <174485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174485#issuecomment-1137291664
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These 0.15.X-N releases are all automated preview releases.  See the notes: https://github.com/purescript/purescript/releases/tag/v0.15.3-3, and the announcement on Discourse: https://discourse.purescript.org/t/purescript-continuous-prereleases/3006

These aren't stable releases, and probably shouldn't be added to Nixpkgs (at the very least, they shouldn't become the top-level `purescript` derivation).  I've changed this PR to a draft so that it doesn't get merged.
