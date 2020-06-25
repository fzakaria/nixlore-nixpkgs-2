From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flake8: fix dependencies
Date: Thu, 25 Jun 2020 11:38:14 +0000
Message-ID: <90366.c649487303@nixpkgs.nixlore.dev>
In-Reply-To: <90366@nixpkgs.nixlore.dev>
References: <90366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90366#issuecomment-649487303
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot confirm this on d35735ae2544d5dccb2ae7f8bcae5383e50cddbd:

```
$ nix-shell -p python3.pkgs.flake8 --run 'flake8 --version'
3.8.3 (mccabe: 0.6.1, pycodestyle: 2.6.0, pyflakes: 2.2.0) CPython 3.8.3 on Linux
```
