From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] firefox: take LLVM tools from buildStdenv
Date: Fri, 21 May 2021 13:29:26 +0000
Message-ID: <123886.c845950965@nixpkgs.nixlore.dev>
In-Reply-To: <123886@nixpkgs.nixlore.dev>
References: <123886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123886#issuecomment-845950965
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we are using the correct binutils actually, we should probably just set `AR=llvm-ar` etc. since they are correctly added to `PATH`…

Would make such a change on staging though since I'm not sure if there may be any sideeffects. This seems like the safer fix.
