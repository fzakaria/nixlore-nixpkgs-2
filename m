From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 1.12.2 -> 2.0.0, yyjson: init at 0.7.0
Date: Wed, 16 Aug 2023 14:07:51 +0000
Message-ID: <249428.c1680687271@nixpkgs.nixlore.dev>
In-Reply-To: <249428@nixpkgs.nixlore.dev>
References: <249428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249428#issuecomment-1680687271
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249428` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fastfetch

I get this when trying to run the executable. Just trying to figure it out real quick.
```
./results/fastfetch/bin/fastfetch                                                                                            in bash at 09:10:38
Error: unknown option: --terminal-font-key
```
Looks like my 1.12.2 config doesn't work with 2.0 but executable runs fine when I remove it or generate the new json config file.
