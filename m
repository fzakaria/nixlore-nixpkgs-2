From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 17:02:18 +0000
Message-ID: <153386.c1005003791@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1005003791
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drawback is that if you fetch the same tarball via another method, you'll get a different hash.

Ideally derivation name wouldn't be part of the hash, but here we are today.

I also understand the need to figure out whats in the derivation, so it's a tradeoff.
