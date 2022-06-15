From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuild: put findutils in nativeBuildInputs explicitly
Date: Wed, 15 Jun 2022 19:22:58 +0000
Message-ID: <177682.c1156839549@nixpkgs.nixlore.dev>
In-Reply-To: <177682@nixpkgs.nixlore.dev>
References: <177682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177682#issuecomment-1156839549
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should target staging-next if this issue is in fact already present in staging-next.

Done.

Note that if https://github.com/NixOS/nixpkgs/pull/177789 works as expected (still verifying it -- needs global rebuild) and is merged then this PR not necessary, although it might still be a good idea from a hygiene perspective (packages really should not be fooling `setup.sh` into using different `stdenv`-tools).

I should know if #177789 works in about six hours or so.
