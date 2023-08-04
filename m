From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {libbsd,libmd}: update
Date: Fri, 04 Aug 2023 10:37:16 +0000
Message-ID: <247082.c1665397650@nixpkgs.nixlore.dev>
In-Reply-To: <247082@nixpkgs.nixlore.dev>
References: <247082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247082#issuecomment-1665397650
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

501-1000 rebuilds for Linux is more than I expected. Should this go to `staging` instead? There's no `stdenv` change and I'm guessing that most of the rebuilds are leaf packages, but I can retarget this if desired. (Is there any way to see a list of packages needing rebuild from ofborg?)
