From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcHEAD: 9.3.20220406 -> 9.5.20220921
Date: Sun, 28 Aug 2022 12:19:12 +0000
Message-ID: <179184.c1229445392@nixpkgs.nixlore.dev>
In-Reply-To: <179184@nixpkgs.nixlore.dev>
References: <179184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179184#issuecomment-1229445392
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but only for GHC HEAD. After evaluating the situation it does not seem worth it to port any GHC expression before 9.5 to hadrian, some of the features we need are broken and won't be fixed, there is no performance improvement for our use case.
