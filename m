From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy3 fails to build, can't find zlib
Date: Sat, 09 Apr 2022 17:30:47 +0000
Message-ID: <167115.c1094090842@nixpkgs.nixlore.dev>
In-Reply-To: <167115@nixpkgs.nixlore.dev>
References: <167115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167115#issuecomment-1094090842
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding zlib fed to pypy37 with the patch from #167395 definitely lets the build succeed and the resulting executable runs
