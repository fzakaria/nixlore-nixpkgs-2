From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwgen_secure: fix missing words.txt
Date: Thu, 24 Feb 2022 14:59:57 +0000
Message-ID: <161585.c1049946807@nixpkgs.nixlore.dev>
In-Reply-To: <161585@nixpkgs.nixlore.dev>
References: <161585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161585#issuecomment-1049946807
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to help test this bugfix =/ This is the only way I know how to test such PRs:
```bash
nix run github:peterhoeg/nixpkgs/f/pwgen_secure#spwgen w
error: cannot find flake attribute 'github:peterhoeg/nixpkgs/f/pwgen_secure#spwgen'
```

This is how I've helped testing #157907, if you've got another equally simple/flaked way, please let me know!

Hypothesis: It's because of your `f/` branch prefix?
