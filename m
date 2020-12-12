From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Sat, 12 Dec 2020 12:49:55 +0000
Message-ID: <104810.c743751363@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-743751363
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking at these changes in Plasma 5.19 and Plasma 5.20, and I strongly suspect that our `startplasma` patches were not updated correctly for Plasma 5.20:

https://invent.kde.org/plasma/plasma-workspace/-/commit/c673a832263036e239587c9a2bbe57e2209db905
https://invent.kde.org/plasma/plasma-workspace/-/commit/45ca31099613c3742fd7f9c88544944fe08404ca

I can't find any error message from `kded5`, so I suspect that we aren't starting it at all.
