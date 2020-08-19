From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcHEAD: Mark "exceptions" as a core library
Date: Wed, 19 Aug 2020 10:02:46 +0000
Message-ID: <95788.c676069768@nixpkgs.nixlore.dev>
In-Reply-To: <95788@nixpkgs.nixlore.dev>
References: <95788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95788#issuecomment-676069768
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried safe-exceptions which is pretty dependency-light, however it did compile successfully both with and without this patch.

That is somewhat confusing.

Although like you say, it seems like this is necessary, so maybe we should go ahead and merge it even if you can't get some sort of reproducible example.
