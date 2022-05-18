From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc/ghcjs 8.6
Date: Wed, 18 May 2022 05:10:32 +0000
Message-ID: <172802.c1129572919@nixpkgs.nixlore.dev>
In-Reply-To: <172802@nixpkgs.nixlore.dev>
References: <172802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172802#issuecomment-1129572919
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tysonzero Using ghc 8.6 on the latest nixpkgs would not work smoothly / at all, there would be a number of haskell packages which would fail to compile. And I dont think the haskell package maintainers would be willing to add the ghc 8.6 back. In the current situation the ideal solution is to get the ghcjs 8.10 fixed.

Nevertheless you can still use ghc/ghcjs 8.6 in your projects by including an older nixpkgs, just for the ghc/ghcjs, and then doing an override of the ghc/ghcjs in the latest nixpkgs. Of course things would be quite broken in my opinion.
