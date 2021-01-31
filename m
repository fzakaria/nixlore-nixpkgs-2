From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda packages are incompatible with -Werror
Date: Sun, 31 Jan 2021 19:12:14 +0000
Message-ID: <111460.c770433554@nixpkgs.nixlore.dev>
In-Reply-To: <111460@nixpkgs.nixlore.dev>
References: <111460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111460#issuecomment-770433554
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think attempting an upstream fix first would be better. I just made the issue for some visibility

That would be better, yes. How are the chances for that happening?

> It's not usual to have to build a package for every combination of compiler flags

Actually if you rebuild a Haskell package with cabal with different compiler flags, it will rebuild the package. That's sort of the same what's happening here, isn't it?
