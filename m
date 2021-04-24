From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyflunearyou: switch to disabledTestPaths
Date: Sat, 24 Apr 2021 06:49:34 +0000
Message-ID: <117075.c826045577@nixpkgs.nixlore.dev>
In-Reply-To: <117075@nixpkgs.nixlore.dev>
References: <117075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117075#issuecomment-826045577
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @fabaff Can you push the override?
> 
> Not, at the moment. `pyflunearyou` > 2.0 now uses poetry while older releases were setuptools-based. Need to figure out how this is handled or it's even possible and make sense.

Maybe using the wheel also would work? https://pypi.org/project/pyflunearyou/#files
It does not bundle pre-compiled files.
