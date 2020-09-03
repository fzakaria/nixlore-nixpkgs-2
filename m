From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transmission: use freeformType on settings and various fixes
Date: Thu, 03 Sep 2020 15:37:48 +0000
Message-ID: <96655.c686576891@nixpkgs.nixlore.dev>
In-Reply-To: <96655@nixpkgs.nixlore.dev>
References: <96655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96655#issuecomment-686576891
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse There's different options for different ports now, `openPeerPorts` and `openRPCPort`. I think it makes sense to not use `openFirewall` to avoid confusion.
