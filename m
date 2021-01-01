From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] KDE Applications: 20.12.0, KDE Frameworks: 5.77, dependencies, patches
Date: Fri, 01 Jan 2021 13:43:20 +0000
Message-ID: <107666.c753318324@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666#issuecomment-753318324
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the hashes calculated by the previous script don't match the ones provided on the websites (is that just a different encoding of the same hash?)
> 
> Yes, this is just an encoding issue. The upstream websites undoubtedly list the SHA256 hashes in the conventional hexadecimal (base-16) notation, but all the Nix tools use base-32 (compact, but idiosyncratic).

Okay. Then my script really would just improve the speed of generating srcs.nix. This does not justify the complexity, as this is not done that often, I guess.

@ttuegel any objections towards rebasing this branch on latest staging?
Also: is this form of PR fine or should I split this into more fine grained PRs?
