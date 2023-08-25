From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Fri, 25 Aug 2023 13:57:06 +0000
Message-ID: <251365.c1693402213@nixpkgs.nixlore.dev>
In-Reply-To: <251365@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#issuecomment-1693402213
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested multiple binaries without success because I am running X11/i3, so it obviously fails, but binaries do not crash for wrong reasons.

It has an X11 backend — I think you should be able to run cosmic-comp. What errors?

EDIT: alternatively, you can of course try running cosmic-comp in its own VT.
