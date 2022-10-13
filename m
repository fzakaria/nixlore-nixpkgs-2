From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use upstream make install
Date: Thu, 13 Oct 2022 15:03:36 +0000
Message-ID: <195744.c1277761526@nixpkgs.nixlore.dev>
In-Reply-To: <195744@nixpkgs.nixlore.dev>
References: <195744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195744#issuecomment-1277761526
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't buid for me

strange, I have no such eval error. I can build 2.5.2 with qt5 just fine, as far as the qt6 version, I don't get an eval error but I haven't had a chance to build it fully yet from this branch, since it seems webengine wants to build from scratch again even though I built it for another PR last week :facepalm: 

However, I did build qt6 version from the same commit cherry-picked to the branch where I built webengine already, and I am typing to you from that build right now. I will run a nixpkgs-review on it myself, but it will take a while to build webengine again before the results come in.
