From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc942: make it work
Date: Tue, 20 Sep 2022 14:49:39 +0000
Message-ID: <191618.c1252470824@nixpkgs.nixlore.dev>
In-Reply-To: <191618@nixpkgs.nixlore.dev>
References: <191618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191618#issuecomment-1252470824
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for working on this! This is much needed. I am a bit weary of just carrying forward all those overrides without being sure if they are all needed/desirable. On the other hand this is probably the smart thing to do.

Currently you are including a breaking change for callCabal2nixWithOptions in this PR was that maybe a mistake?
