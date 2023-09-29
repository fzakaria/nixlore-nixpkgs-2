From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mps: build with gcc10
Date: Fri, 29 Sep 2023 17:48:55 +0000
Message-ID: <175009.c1741278244@nixpkgs.nixlore.dev>
In-Reply-To: <175009@nixpkgs.nixlore.dev>
References: <175009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175009#issuecomment-1741278244
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can close this PR:
* it seems it was already (accidentally) switch to gcc10 by #175177
* upstream has since released a new version that doesn't appear to have the problem anymore #258072
