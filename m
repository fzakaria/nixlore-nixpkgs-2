From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Sat, 17 Dec 2022 10:43:19 +0000
Message-ID: <206284.c1356169273@nixpkgs.nixlore.dev>
In-Reply-To: <206284@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#issuecomment-1356169273
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's possible to re-build a serviceable manual that corresponds to what we ship on each version, bun only with the exact font versions we specify.

Would it be acceptable for you if we'd build the manual with our distribution fonts but not verify that it's layout is exactly as it should be i.e, not "testing it" after building it?

Since we don't have all of the required fonts currently in Nixpkgs, in any case perhaps it'd be better to disable building the manual at least in the meantime. Perhaps in the future we can download it from CI straight into the `.docs` output, which is preferred IMO over using an upstream provided bundle of the fonts.
