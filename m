From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] libretro.mame2016: fix build with gnumake-4.3
Date: Fri, 30 Oct 2020 18:32:51 +0000
Message-ID: <102078.c719726011@nixpkgs.nixlore.dev>
In-Reply-To: <102078@nixpkgs.nixlore.dev>
References: <102078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102078#issuecomment-719726011
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased onto #102145 and marked it as broken on Darwin only. I can reproduce the error on Linux using `clangStdenv`, so I'll try to make that work on Linux and open a new PR to fix it on master.
