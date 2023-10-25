From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv.mkDerivation: Reject MD5 in outputHash
Date: Wed, 25 Oct 2023 22:58:30 +0000
Message-ID: <255150.c1780170605@nixpkgs.nixlore.dev>
In-Reply-To: <255150@nixpkgs.nixlore.dev>
References: <255150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255150#issuecomment-1780170605
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That date is mostly meant for breaking changes to builds, but I can merge it before then :)

Though indeed since this is technically a breaking change, I guess it wouldn't hurt to write a short note on it in the [backwards incompatibilies section of the release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md#backward-incompatibilities-sec-release-2311-incompatibilities). Can you do that?
