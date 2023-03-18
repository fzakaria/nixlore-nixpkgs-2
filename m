From: "chenlijun99" <chenlijun99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 18 Mar 2023 11:04:59 +0000
Message-ID: <160923.c1474814641@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1474814641
X-GitHub-Login: chenlijun99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight Thanks for your patch. A few days ago it landed on NixOS unstable so I tried it.. It seems that it fixed opening folders with `xdg-open` but didn't fix opening files. I'm still having the same behaviour that @MathiasSven showed in https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1411872545
