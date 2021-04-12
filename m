From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash 4.4 fails to cross-compile for Windows (pkgsCross.mingwW64.bash)
Date: Mon, 12 Apr 2021 08:25:08 +0000
Message-ID: <119206.c817601291@nixpkgs.nixlore.dev>
In-Reply-To: <119206@nixpkgs.nixlore.dev>
References: <119206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119206#issuecomment-817601291
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the issue here isn't bash but rather the fact that I'm trying to build it to begin with?

I believe this is correct.

Bash doesn't natively support Windows - you need to build for Cygwin (or MSYS) instead
