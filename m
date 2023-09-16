From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: accept SRI in hex and base32
Date: Sat, 16 Sep 2023 21:59:25 +0000
Message-ID: <199660.c1722324875@nixpkgs.nixlore.dev>
In-Reply-To: <199660@nixpkgs.nixlore.dev>
References: <199660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199660#issuecomment-1722324875
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PS: One possibly-unobvious goal, in making a maintainer script and PRs to progressively move drvs to `hash`, is discover the shortcomings in current tooling.

For instance, one of the `firefox` packagers pointed out their automated updater doesn't emit SRI-format hashes, so I split out the change into #255518 and submitted a patch that makes it do so.
