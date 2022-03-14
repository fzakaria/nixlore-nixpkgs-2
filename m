From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [21.11] backport factorio updates
Date: Mon, 14 Mar 2022 02:00:11 +0000
Message-ID: <163982.c1066260541@nixpkgs.nixlore.dev>
In-Reply-To: <163982@nixpkgs.nixlore.dev>
References: <163982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163982#issuecomment-1066260541
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why "factorio" failed during nixpkgs-rebuild. Might have been network/dns issues. I was able to install it manually:
> 
> ```
> $ factorio --version
> Version: 1.1.53 (build 59373, linux64, full)
> Binary version: 64
> Map input version: 0.18.0-0
> Map output version: 1.1.53-0
> ```
> 
> I tested:
> 
>     * demo and stable versions (client and headless): Game starts.
> 
>     * experimental versions (client and headless): Game starts, I can connect to the server and play.

Because nixpkgs-reivew explicitly passes a config, so it doesn't inherit from your local config which has the factorio info need to fetch it.
