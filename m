From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sun, 22 Oct 2023 00:58:57 +0000
Message-ID: <234651.c1773960014@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1773960014
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress:

* Split the documentation part into a new PR #262648 for further discussion.
* Add `lib.applyToOverridable` as a general approach to modify an "overridable" (attribute sets that comes with attributes that enable overriding, including derivations produced by `stdenv.mkDerivation`) and all its overriding results. Cover it with unit tests in `pkgs/test/overriding.nix`.
* Define `lib.extendMkDerivationModified` with `lib.extendMkDerivation` and `lib.applyToOverridable`.
