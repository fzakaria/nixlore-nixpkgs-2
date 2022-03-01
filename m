From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bandit: 1.7.2 -> 1.7.3
Date: Tue, 01 Mar 2022 20:08:11 +0000
Message-ID: <162209.r896769954@nixpkgs.nixlore.dev>
In-Reply-To: <162209@nixpkgs.nixlore.dev>
References: <162209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162209#pullrequestreview-896769954
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works like a charm, I would merge

```
[kamadorueda@nixos:/data/nixpkgs]$ nix build .?ref=bot/auto-update/python3.10-bandit#python310Packages.bandit

[kamadorueda@nixos:/data/nixpkgs]$ ./result/bin/bandit --version
bandit 1.7.3
  python version = 3.10.2 (main, Jan 13 2022, 19:06:22) [GCC 10.3.0]
```

nixpkgs-review does not report changes

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
