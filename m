From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_production: 525.89.02 -> 525.105.17
Date: Sat, 01 Apr 2023 02:42:11 +0000
Message-ID: <223939.c1492803548@nixpkgs.nixlore.dev>
In-Reply-To: <223939@nixpkgs.nixlore.dev>
References: <223939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223939#issuecomment-1492803548
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This also breaks the heuristic we use to disable ibt (drivers >= 530), might need to add a passthru override property.

What about lowering the bar to `525.105`?
