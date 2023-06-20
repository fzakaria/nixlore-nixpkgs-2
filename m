From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Tue, 20 Jun 2023 18:04:37 +0000
Message-ID: <211672.c1599267023@nixpkgs.nixlore.dev>
In-Reply-To: <211672@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#issuecomment-1599267023
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into that @Mathnerd314. Indeed LuaTeX seems to work for me as a drop in replacement in this case. 

I agree with @emilazy that perhaps there could be a fixed varient of the package for folks using some software that doesn't have an easy substitute like I do. I originally just got an error that was something to the effect of `Invalid font` without changing anything other than `nixpkgs` version. I only became aware that variable fonts could be a problem by finding this commit in nixpkgs after checking many other places for errors. So it would be good to have an easy solution for people who encounter similar problems.
