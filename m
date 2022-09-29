From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Thu, 29 Sep 2022 09:27:10 +0000
Message-ID: <189028.c1262015176@nixpkgs.nixlore.dev>
In-Reply-To: <189028@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#issuecomment-1262015176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could we not fix this in the stub and have all packages patch the path to the stub instead?
> 
> I'm not sure I follow, what exactly are you suggesting? Trying to use e.g. `nvidia-smi` linked against the stub won't work
> 
> > substituteInPlace to replace the string libnvidia-ml.so.1 by /run/opengl-driver/lib/libnvidia-ml.so.1
> 
> It's crude, but that's what i was thinking of

done
