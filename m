From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-config is unusable with static libraries and cross compilation
Date: Fri, 17 Jun 2022 10:14:26 +0000
Message-ID: <148117.c1158724542@nixpkgs.nixlore.dev>
In-Reply-To: <148117@nixpkgs.nixlore.dev>
References: <148117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148117#issuecomment-1158724542
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not in this case, we'll need ~~to adapt `llvm-config.patch`~~ or revert the offending PR. We probably should also be thinking about adding some tests guarding that this keeps working…
