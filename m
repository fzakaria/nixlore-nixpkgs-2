From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] emacs: adapt substituteInPlace invocation to sync with upstream
Date: Fri, 30 Sep 2022 02:54:23 +0000
Message-ID: <193621.c1263043867@nixpkgs.nixlore.dev>
In-Reply-To: <193621@nixpkgs.nixlore.dev>
References: <193621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193621#issuecomment-1263043867
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~On staging, openblas 3.21 isn't building right now on aarch64-linux, causing the test failure there.~~

~~I'm not knowledgeable with Darwin, so I would appreciate it if someone could offer some feedback on the build failures there. The x86_64 Darwin failure seems like it's not my fault, whereas I'm not sure what to think about the aarch64-darwin failure; does native-compiled Emacs 28 actually build on Darwin? I see that build missing on Hydra while other Emacs 28 builds succeed, for example https://hydra.nixos.org/eval/1782702?filter=emacs28&compare=1782635&full=#tabs-still-succeed.~~

Decided to target `master` since the mass rebuilds are simply Emacs packages.
