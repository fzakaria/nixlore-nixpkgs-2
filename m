From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tee-supplicant: add tee-supplicant module (and more)
Date: Fri, 06 Dec 2024 03:01:16 +0000
Message-ID: <237613.c2522020243@nixpkgs.nixlore.dev>
In-Reply-To: <237613@nixpkgs.nixlore.dev>
References: <237613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237613#issuecomment-2522020243
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a DRAFT PR containing a rebase of this PR: https://github.com/NixOS/nixpkgs/pull/362293

Rebasing was fairly easy. It seems the only conflicts were caused by unrelated additions in:

* `pkgs/top-level/all-packages.nix`
* `nixos/doc/manual/release-notes/rl-2311.section.md`
* `nixos/tests/all-tests.nix`

It looks like there are some failing tests that need to be addressed, too.
