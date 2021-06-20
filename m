From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] pythonPackages.certifi: does not support python2
Date: Sun, 20 Jun 2021 16:40:27 +0000
Message-ID: <127563.c864580750@nixpkgs.nixlore.dev>
In-Reply-To: <127563@nixpkgs.nixlore.dev>
References: <127563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127563#issuecomment-864580750
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixops-committers This effectively prevents nixops from being built on 21.05.

```
❯ nom-build -A nixops
error: certifi-2021.05.30 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
