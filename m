From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: init at unstable-2020-12-14
Date: Fri, 01 Jan 2021 23:02:10 +0000
Message-ID: <108164.c753401036@nixpkgs.nixlore.dev>
In-Reply-To: <108164@nixpkgs.nixlore.dev>
References: <108164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108164#issuecomment-753401036
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.
> 
> Result of `nixpkgs-review pr 108164` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build and are new build failure:
> 
> ```
> [...]
> make[4]: Leaving directory '/build/source'
> make  install-data-hook
> make[4]: Entering directory '/build/source'
> test -d /var/lib/solanum/log/solanum || mkdir -p /var/lib/solanum/log/solanum
> mkdir: cannot create directory '/var': Permission denied
> [...]
> make: *** [Makefile:778: install] Error 2
> ```

Resolved in https://github.com/NixOS/nixpkgs/pull/108164/commits/4a0ea18cd4a4b52d1334679fe3adcef78db04632
