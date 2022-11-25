From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Fri, 25 Nov 2022 23:13:10 +0000
Message-ID: <202754.c1327926040@nixpkgs.nixlore.dev>
In-Reply-To: <202754@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#issuecomment-1327926040
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that sapling also starts a background daemon when it's first invoked that continues to exist under your login session; this is true of both macOS and Linux (and probably Windows.) I suspect there's some potential interaction here between the two that might be causing the fault. See also: facebook/sapling#261
