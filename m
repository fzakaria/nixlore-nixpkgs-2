From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.27 -> 0.28
Date: Mon, 01 May 2023 22:28:02 +0000
Message-ID: <229373.c1530447153@nixpkgs.nixlore.dev>
In-Reply-To: <229373@nixpkgs.nixlore.dev>
References: <229373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229373#issuecomment-1530447153
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` currently fails to build the same packages as #229364:

```
7 packages failed to build:
glasgow glasgow.dist openroad python310Packages.cocotb python310Packages.cocotb.dist python311Packages.cocotb python311Packages.cocotb.dist
```

Indicating no regressions from the yosys bump.
