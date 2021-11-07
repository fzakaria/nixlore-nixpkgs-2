From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pur: 5.4.1 -> 5.4.2; fix build
Date: Sun, 07 Nov 2021 01:46:26 +0000
Message-ID: <144955.c962537496@nixpkgs.nixlore.dev>
In-Reply-To: <144955@nixpkgs.nixlore.dev>
References: <144955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144955#issuecomment-962537496
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this looks wrong:

```
~/Projects/nixpkgs pur
❯ nix-build -A python3Packages.pur
/nix/store/5pkjwwxq3ya8as98gk9a3sz0bf0d3431-python3.9-pur-5.4.2

~/Projects/nixpkgs pur
❯ nix-build -A python38Packages.pur
/nix/store/5pkjwwxq3ya8as98gk9a3sz0bf0d3431-python3.9-pur-5.4.2
```
