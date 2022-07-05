From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: remove dependencies: qtbase qtwayland
Date: Tue, 05 Jul 2022 11:03:11 +0000
Message-ID: <174946.c1174929797@nixpkgs.nixlore.dev>
In-Reply-To: <174946@nixpkgs.nixlore.dev>
References: <174946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174946#issuecomment-1174929797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this doesn't have the advertised affect, and so perhaps this should be reverted, unless/until we find the problem.

It has at least one effect: It reduces closure size and I would like to keep that.

If qtwayland needs to be added back to the hook, we should think about an extra hook or make qtwayland optional.
