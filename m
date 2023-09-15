From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uim: disable qt support
Date: Fri, 15 Sep 2023 11:31:02 +0000
Message-ID: <255091.c1721122500@nixpkgs.nixlore.dev>
In-Reply-To: <255091@nixpkgs.nixlore.dev>
References: <255091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255091#issuecomment-1721122500
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did test that the dead code compiles successfully and observed that binaries with `-qt5` are added to `result/bin`, so I think it is good enough for the moment.
