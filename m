From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.package: only call toDerivation when necessary
Date: Wed, 09 Mar 2022 14:18:15 +0000
Message-ID: <163443.c1062967268@nixpkgs.nixlore.dev>
In-Reply-To: <163443@nixpkgs.nixlore.dev>
References: <163443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163443#issuecomment-1062967268
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this was introduced in 214d4fb73cd5c2aab6718a38b35c8b5217f0f200

> wouldn't `toDerivation = builtins.storePath` be enough? Why do we need a fake derivation?

There's value in normalizing the input, but it does feel a bit over-engineered.
