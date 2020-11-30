From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Propagate packageOverrides to pythonForBuild
Date: Mon, 30 Nov 2020 10:49:47 +0000
Message-ID: <105113.c735709546@nixpkgs.nixlore.dev>
In-Reply-To: <105113@nixpkgs.nixlore.dev>
References: <105113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105113#issuecomment-735709546
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. It would be nice to communicate that before merging this yourself.

`.overrideScope'` still led to the same issue?

@Ericson2314 seems like, while splicing is now fixed, overrides are not yet taken into account.

We'll need to make a test for this feature.
