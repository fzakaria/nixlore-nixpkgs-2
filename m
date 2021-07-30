From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2 and python3: build unoptimized bytecode again
Date: Fri, 30 Jul 2021 07:03:19 +0000
Message-ID: <120858.c889677504@nixpkgs.nixlore.dev>
In-Reply-To: <120858@nixpkgs.nixlore.dev>
References: <120858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120858#issuecomment-889677504
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does setting PYTHONHASHSEED do anything? Or was that already attempted?

That's already being taken care off. `PYTHONHASHSEED` is set to 0 during builds.

I don't want to be dismissive to help but all that's keeping us from fully reproducible builds is an upstream bug: frozensets lose order when serialized.
