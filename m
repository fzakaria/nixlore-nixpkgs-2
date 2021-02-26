From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ublock-origin: Init at 1.33.2
Date: Fri, 26 Feb 2021 21:18:04 +0000
Message-ID: <113976.c786898804@nixpkgs.nixlore.dev>
In-Reply-To: <113976@nixpkgs.nixlore.dev>
References: <113976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113976#issuecomment-786898804
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For Chromium, another option is to install with a group policy.
How about ungoogled-chromium? Try
```
nix shell -p ungoogled-chromium
chromium -p $(mktemp -d)
```
Ungoogled chromium intentionally disables the webstore, hence it cant turn "cjpalhdlnbpafiamejdnhcphjbkeiagm" into a usable extension. Unless you run normal chromium first, it wont install or update extensions.
