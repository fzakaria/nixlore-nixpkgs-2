From: "jackpot51" <jackpot51@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Mon, 21 Mar 2022 20:31:08 +0000
Message-ID: <163374.c1074389802@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1074389802
X-GitHub-Login: jackpot51
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a minimal fix for this, I ran the following and after that `nix-env` was operational:

```
env NIX_PATH="REPEAT=/dev/null" nix-env --upgrade
```
