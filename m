From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk: 15.0.1-ga -> 16+36
Date: Thu, 08 Apr 2021 20:21:09 +0000
Message-ID: <116717.c816152060@nixpkgs.nixlore.dev>
In-Reply-To: <116717@nixpkgs.nixlore.dev>
References: <116717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116717#issuecomment-816152060
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://forum.kodi.tv/showthread.php?tid=233523&pid=2065257#pid2065257
> java is needed for swig, which we use to generate parts of our code(interfaces like json-rpc and python).
It is only needed during bootstrap phase.
It is possible to ship pre-bootstrapped code, which is what gentoo does iirc. 

This makes me wonder if we even actually need `java` in `kodi`... 🤔
