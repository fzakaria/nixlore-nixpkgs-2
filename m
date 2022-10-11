From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.callCabal2nix: allow setting source filter
Date: Tue, 11 Oct 2022 17:09:30 +0000
Message-ID: <195285.c1275012695@nixpkgs.nixlore.dev>
In-Reply-To: <195285@nixpkgs.nixlore.dev>
References: <195285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195285#issuecomment-1275012695
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that is incorrect: the default source filter is too strict

Right, I missed that, a bit sleepy today.

> Oh, wait, do you mean that canCleanSource is false if it's already cleaned? That would make sense.

This is something to investigate, but probably also very obscure and non-obvious, so having a real API for this may be better.
