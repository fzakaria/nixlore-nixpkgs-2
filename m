From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Sat, 08 May 2021 07:08:37 +0000
Message-ID: <122158.r654966453@nixpkgs.nixlore.dev>
In-Reply-To: <122158@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#pullrequestreview-654966453
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the right direction. Less abuse of FODs for fetching a random set of dependencies.

If we merge this in we need at least one test that checks that the feature isn't broken. Any small packaging test might do as long as it makes use of outputHash and whatever else we might end up with.
