From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable udevSupport in SDL
Date: Sat, 23 Jul 2022 11:09:55 +0000
Message-ID: <182558.c1193107574@nixpkgs.nixlore.dev>
In-Reply-To: <182558@nixpkgs.nixlore.dev>
References: <182558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182558#issuecomment-1193107574
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going through the history of all-packages I see it was enabled years ago, but I can't see why/when was it disabled. 
I found it, this was the commit 
8abc1cccfbf5b72f90f71627f8a13ddccf4c3670
The intention of it was good, but it seems like by accident it set the flag to false in linux.
