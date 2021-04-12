From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash 4.4 fails to cross-compile for Windows (pkgsCross.mingwW64.bash)
Date: Mon, 12 Apr 2021 14:49:10 +0000
Message-ID: <119206.c817876046@nixpkgs.nixlore.dev>
In-Reply-To: <119206@nixpkgs.nixlore.dev>
References: <119206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119206#issuecomment-817876046
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bash doesn't natively support Windows - you need to build for Cygwin (or MSYS) instead

I'm actually only building bash transitively, so it sounds like one package in my dependency graph is not properly packaged for Windows. I'll have to hunt down the offender.

Thanks!
