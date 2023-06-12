From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sqitch 1.3.1: Can't locate Algorithm/Backoff/Exponential.pm in @INC
Date: Mon, 12 Jun 2023 15:07:46 +0000
Message-ID: <237321.c1587534968@nixpkgs.nixlore.dev>
In-Reply-To: <237321@nixpkgs.nixlore.dev>
References: <237321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237321#issuecomment-1587534968
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datafoo Could you please try
```bash
nix build github:johnrichardrinehart/nixpkgs/fix/sqitch-add-algorithm-backoff#sqitchPg && ./result/bin/sqitch
```
from #237371 ?
