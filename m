From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitoolPackages.new-engine: A62 -> A71
Date: Sun, 04 May 2025 10:49:51 +0000
Message-ID: <240420.r2813426013@nixpkgs.nixlore.dev>
In-Reply-To: <240420@nixpkgs.nixlore.dev>
References: <240420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240420#pullrequestreview-2813426013
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Have some nits.
Packages do build on `x86_64-linux`. Cross is broken because qt cross is a mess right now, can't really test the package itself. Building against musl and LLVM right now, but that'll take a few hours and is probably not blocking either.
