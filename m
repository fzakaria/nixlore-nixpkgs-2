From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: fix build dependency on SDL2
Date: Tue, 09 Jun 2020 12:11:02 +0000
Message-ID: <89843.c641248234@nixpkgs.nixlore.dev>
In-Reply-To: <89843@nixpkgs.nixlore.dev>
References: <89843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89843#issuecomment-641248234
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a C/C++ developer, so it's a bit hard for me to know. There is a notion of dynamic SDL2 [here](https://github.com/diasurgical/devilutionX/blob/master/CMake/FindSDL2.cmake#L7), but only for windows AFAIK.

I just managed to make it work with some local upstream changes in their `CMakeLists.txt`. I'll create an upstream PR and see what happens. 

I'm closing this PR for now. Thank you @aanderse for your help!
