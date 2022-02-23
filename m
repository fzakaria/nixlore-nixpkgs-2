From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-{lib-}src: deprecate phases
Date: Wed, 23 Feb 2022 22:19:11 +0000
Message-ID: <161533.r891764857@nixpkgs.nixlore.dev>
In-Reply-To: <161533@nixpkgs.nixlore.dev>
References: <161533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161533#pullrequestreview-891764857
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`rustPlatform.rustcSrc` doesn't build.

Also need to confirm the phases that are now being run (e.g. `fixupPhase`) don't actually break anything that depends on these.
