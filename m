From: "PoisonPhang" <PoisonPhang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix fails with latest github runner
Date: Fri, 16 Feb 2024 20:25:41 +0000
Message-ID: <227269.c1949283399@nixpkgs.nixlore.dev>
In-Reply-To: <227269@nixpkgs.nixlore.dev>
References: <227269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227269#issuecomment-1949283399
X-GitHub-Login: PoisonPhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also started hitting this while setting up a new self-hosted runner. I'm using version `2.313.0` of github-runner.
Failing on `actions/checkout@v4`

```
/nix/store/zcw1hddb1r851iniqisc7pgy7nkhq8b5-github-runner-2.313.0/lib/externals/node20/bin/node: /nix/store/6plx60y4x4q2lfp6n7190kaihyxr7m1w-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/dazr5b507ln5dbxhh3jfm81payb7g7iz-icu4c-73.2/lib/libicuuc.so.73)
```
