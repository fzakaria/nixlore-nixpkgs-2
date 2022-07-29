From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kmymoney fails to build
Date: Fri, 29 Jul 2022 12:33:34 +0000
Message-ID: <182499.c1199224799@nixpkgs.nixlore.dev>
In-Reply-To: <182499@nixpkgs.nixlore.dev>
References: <182499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182499#issuecomment-1199224799
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Before creating a PR, I'm going to try whether just changing `DEPRECATED` to `KMM_MYMONEY_DEPRECATED` also works or whether the changes to the imports are also needed.)

That (https://github.com/NixOS/nixpkgs/commit/a4a07c415fca684cffb68e4cc7d709a17436e3f5) _does_ indeed work, but I can't seem to find where `KMM_MYMONEY_DEPRECATED` is defined, so I have _no idea_ what the effect is (other that it gets the software to compile and run).
