From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: remove dependencies: qtbase qtwayland
Date: Mon, 04 Jul 2022 22:08:13 +0000
Message-ID: <174946.c1174422158@nixpkgs.nixlore.dev>
In-Reply-To: <174946@nixpkgs.nixlore.dev>
References: <174946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174946#issuecomment-1174422158
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this doesn't have the advertised affect, and so perhaps this should be reverted, unless/until we find the problem.

x-ref: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1166054615

If we do revert, we should make sure qtwayland is only added on linux.
