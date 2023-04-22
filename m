From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc96.cborg-json: allow base-4.18
Date: Sat, 22 Apr 2023 19:57:26 +0000
Message-ID: <227629.c1518747565@nixpkgs.nixlore.dev>
In-Reply-To: <227629@nixpkgs.nixlore.dev>
References: <227629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227629#issuecomment-1518747565
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

These asserts (including the one for newtype-generics, I was a bit sloppy when merging that) seem a bit brittle to me. There can be a lot of different reasons for those versioned attributes to not exist. I know there is precedent in that file, but those cases may have been particularly clear.

I think the better solution would be to copy `jailbreakForCurrentVersion` from the ghc 9.4 file over and use that one.
