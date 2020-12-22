From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-utils: fix for python2.7
Date: Tue, 22 Dec 2020 17:56:58 +0000
Message-ID: <107415.c749690049@nixpkgs.nixlore.dev>
In-Reply-To: <107415@nixpkgs.nixlore.dev>
References: <107415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107415#issuecomment-749690049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build python-utils on master I get the following:

```
$ nix-build -A python27Packages.python-utils
error: pytest-flakes-4.0.3 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```

We might want to drop python 2.7 completely.
