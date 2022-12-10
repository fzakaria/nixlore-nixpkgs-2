From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Sat, 10 Dec 2022 20:12:03 +0000
Message-ID: <175649.r1212613617@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#pullrequestreview-1212613617
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Without opting in, this builds at least
 - nixosTests.simple
 - nixosTests.acme
 - hci
   - haskell
   - rust
   - go
 - a whole bunch of python, llvm, texlive, nix, ..., through dependencies of the above

This makes me confident that this won't break staging.

Reviewed-by: roberth <roberth@users.noreply.github.com>
