From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rspamd: add sandbox
Date: Sat, 18 Jul 2020 13:06:23 +0000
Message-ID: <93293.c660480543@nixpkgs.nixlore.dev>
In-Reply-To: <93293@nixpkgs.nixlore.dev>
References: <93293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93293#issuecomment-660480543
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some services take the opportunity to read secret files before dropping privileges.

From my experience this was a common pattern in software developed back in the 90s-2000s which start as `root` and then drop privileges, so a very relevant comment :+1:
