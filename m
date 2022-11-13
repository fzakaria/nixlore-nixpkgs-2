From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.black: raise ulimit during checkPhase
Date: Sun, 13 Nov 2022 23:08:25 +0000
Message-ID: <200742.c1312847858@nixpkgs.nixlore.dev>
In-Reply-To: <200742@nixpkgs.nixlore.dev>
References: <200742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200742#issuecomment-1312847858
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did restart the failing build and it did succeed immediately. The builders have a max open files limit of ~1 million, so I'm not sure about the solution. But what confused me more that an x86_64-linux build fail was linked and the supposed fix is applied to darwin only.
