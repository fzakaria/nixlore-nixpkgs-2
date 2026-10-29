From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Thu, 29 Oct 2026 11:59:31 +0000
Message-ID: <205690.c6496047906@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-6496047906
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While my build server is slowly working it's way through https://github.com/NixOS/nixpkgs/pull/575297 (really slowly, why does rust have to be so expensive...), I figured I'd [go for go](https://github.com/NixOS/nixpkgs/pull/580477) on my laptop. Go doesn't only build much quicker, the packages also produce way less issues so far.
I'd also appreciate reviews on https://github.com/NixOS/nixpkgs/pull/573863 and https://github.com/NixOS/nixpkgs/pull/574933, which are the two remaining major prerequisites to `buildRustPackage`, unfortunately they have missed the new staging-next.
