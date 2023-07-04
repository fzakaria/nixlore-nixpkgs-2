From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contributing: lower changelog to should
Date: Tue, 04 Jul 2023 13:11:11 +0000
Message-ID: <241475.c1620226927@nixpkgs.nixlore.dev>
In-Reply-To: <241475@nixpkgs.nixlore.dev>
References: <241475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241475#issuecomment-1620226927
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I strongly disagree with this change. Tracking changelog is not easy in general and encoding redundant data in the Git history seems a good idea on the long run, plus, any package updater should probably read the changelog and therefore have a link to it somewhere, adding this as a message in the commit is trivial and can be automated in a trivial way for people pushing a lot of upgrades.
