From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc944.X11-xft: add missing build-time dependencies
Date: Fri, 03 Feb 2023 21:27:02 +0000
Message-ID: <214129.c1416420165@nixpkgs.nixlore.dev>
In-Reply-To: <214129@nixpkgs.nixlore.dev>
References: <214129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214129#issuecomment-1416420165
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am all for implementing a better solution once we know one. Until then, I believe that simply adding the missing dependencies to fix the build is kinda okay. Those are build-time dependencies only and the override we added does not cause any long-term maintenance costs. Also, the ghc-9.4.4 package set is hardly used by anyone at the moment and fixing builds there in an inperfect way is not going to cause trouble to anyone but, like, expert Haskell uses who choose to live on the bleeding edge.
