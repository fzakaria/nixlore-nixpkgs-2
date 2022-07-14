From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pip: 22.0.4 -> 22.1.2
Date: Thu, 14 Jul 2022 11:39:54 +0000
Message-ID: <178732.c1184343424@nixpkgs.nixlore.dev>
In-Reply-To: <178732@nixpkgs.nixlore.dev>
References: <178732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178732#issuecomment-1184343424
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well if pip-tools is the only thing that regressed and 6.6.2 resolves that I'd say it's sorted? :shrug: 

If there are other issues maybe we undo the backport? It'd be a lot easier to decide if it's an important backport if there was actually a CVE rather than a PRISMA id & I don't have access to the details :/
