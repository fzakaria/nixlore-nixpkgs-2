From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Tue, 22 Mar 2022 19:16:17 +0000
Message-ID: <163374.c1075534823@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1075534823
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, many thanks for your help 💯 really great community help here ❤️ 💟 😍  totally awesome 😄 
I will add this to my docker-build-stuff and will test it. 

> As a minimal fix for this, I ran the following and after that `nix-env` was operational:
> 
> ```
> env NIX_PATH="REPEAT=/dev/null" nix-env --upgrade
> ```
