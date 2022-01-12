From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Remove applications that depend on python2Packages (Part 2)
Date: Wed, 12 Jan 2022 20:30:50 +0000
Message-ID: <154697.c1011426337@nixpkgs.nixlore.dev>
In-Reply-To: <154697@nixpkgs.nixlore.dev>
References: <154697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154697#issuecomment-1011426337
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentioned in https://github.com/NixOS/nixpkgs/pull/154697#issuecomment-1010596920.

Previously:
```
❯ nix-build -A opae
error: pytest-forked-1.4.0 not supported for interpreter python2.7
```

So we don't loose anything either way.
