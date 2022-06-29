From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] haskell.compiler: ghc922 -> ghc923
Date: Wed, 29 Jun 2022 22:47:13 +0000
Message-ID: <179625.c1170567971@nixpkgs.nixlore.dev>
In-Reply-To: <179625@nixpkgs.nixlore.dev>
References: <179625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179625#issuecomment-1170567971
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oooh, I thought it was the default compiler. I apologize. Then no staging of course.

On the other hand: This will break people‘s configuration when they use this compiler because the attribute will be renamed. I don‘t think that’s wise.
