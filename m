From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] D compiler update
Date: Mon, 30 Aug 2021 21:25:57 +0000
Message-ID: <135905.c908710141@nixpkgs.nixlore.dev>
In-Reply-To: <135905@nixpkgs.nixlore.dev>
References: <135905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135905#issuecomment-908710141
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `dmd` failed with [snip]

Ouch. Looks like something platform-specific, as it does not fail for me, and I don't have a Mac. Highly likely it's some DMD regression relating to exception or fibers, as they're what the failing test is handling.

Can you build 2.097.2 manually and compile/run that test file directly?
