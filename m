From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-{lib-}src: deprecate phases
Date: Wed, 23 Feb 2022 22:35:31 +0000
Message-ID: <161533.c1049282325@nixpkgs.nixlore.dev>
In-Reply-To: <161533@nixpkgs.nixlore.dev>
References: <161533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161533#issuecomment-1049282325
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we could add `dontFixup = true;` to be certain.

`fixupPhase` was just an example, stdenv runs several phases.  Probably easier to rewrite these as a `runCommand` than explicitly disabling the phases.
