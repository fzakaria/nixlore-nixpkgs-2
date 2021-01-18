From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.forbiddenfruit: 0.1.3 -> 0.1.4
Date: Mon, 18 Jan 2021 05:05:38 +0000
Message-ID: <109696.r570172966@nixpkgs.nixlore.dev>
In-Reply-To: <109696@nixpkgs.nixlore.dev>
References: <109696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109696#pullrequestreview-570172966
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

tests need to be ran in the installed sitepackages for relative paths to work

```
      from . import ffruit
  ImportError: cannot import name 'ffruit' from 'tests.unit' (/build/forbiddenfruit-0.1.4/tests/unit/__init__.py)

  ----------------------------------------------------------------------
```
