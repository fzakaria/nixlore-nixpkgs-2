From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: Set ZERO_AR_DATE and re-enable LC_UUID on Darwin
Date: Sat, 15 Jul 2023 18:30:38 +0000
Message-ID: <188347.c1636851333@nixpkgs.nixlore.dev>
In-Reply-To: <188347@nixpkgs.nixlore.dev>
References: <188347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188347#issuecomment-1636851333
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can spend some time testing if this still works. Do I understand correctly:

1. Even though `llvm-ar` zeroes out dates, not every package invokes it?
2. While we still use Apple's linker, we need to set `ZERO_AR_DATE`.
