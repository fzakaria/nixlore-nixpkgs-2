From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman doesn't launch after login
Date: Mon, 11 Sep 2023 01:15:25 +0000
Message-ID: <254325.c1713012966@nixpkgs.nixlore.dev>
In-Reply-To: <254325@nixpkgs.nixlore.dev>
References: <254325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254325#issuecomment-1713012966
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, @GetPsyched . Looking at the logs it looks like you're on `v10.15.0` and looking at you're original message it looks like you're on `x86_64-linux`. That's easy because I have access to that arch-os combo.

I'm working to reproduce using
```bash
NIXPKGS_ALLOW_UNFREE=1 nix shell --impure github:nixos/nixpkgs/ca40349951374b558bc49465f92f1ff8856f095d#postman
```
(that commit is just a relatively fresh `master`-branch commit)
