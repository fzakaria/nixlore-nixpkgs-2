From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silice: init at unstable-2022-08-05
Date: Sat, 20 Aug 2022 23:11:54 +0000
Message-ID: <185308.r1079591547@nixpkgs.nixlore.dev>
In-Reply-To: <185308@nixpkgs.nixlore.dev>
References: <185308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185308#pullrequestreview-1079591547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh, edalize tests fail with a lot of missing tools

```
make: xmroot: No such file or directory
make: /tools/bin/xrun: No such file or directory
make: vivado: No such file or directory
make: yosys: No such file or directory
RuntimeError: Command 'verible-verilog-format' not found. Make sure it is in $PATH
```

If we don't have those tools in nixpkgs already I would suggest to ignore the test files with disabledTestFiles for now.
