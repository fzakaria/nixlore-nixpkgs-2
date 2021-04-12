From: "slightknack" <slightknack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passerine: init at 0.9.2
Date: Mon, 12 Apr 2021 07:34:06 +0000
Message-ID: <119054.c817564145@nixpkgs.nixlore.dev>
In-Reply-To: <119054@nixpkgs.nixlore.dev>
References: <119054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119054#issuecomment-817564145
X-GitHub-Login: slightknack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds but doesn't seem to produce any binaries in ./result

[`passerine`](https://github.com/vrtbl/passerine) is just the compiler / vm library. [`aspen`](https://github.com/vrtbl/aspen) acts as a CLI and implements a runtime for Passerine using the `passerine` library, if that makes sense. Currently, passerine is included in aspen using a path dependency, but in the next release I'll switch this to a crates.io dep.

> The Cargo.lock file says that the version is 0.9.1, but the Cargo.toml says it's 0.9.2

That's my bad, I'll bump the version. Right now releasing a new language version is done manually; I'm setting up a GA to do this automatically.
