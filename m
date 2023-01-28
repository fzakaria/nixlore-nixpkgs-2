From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hledger-utils: init at 1.12.1 (also init so far unpackaged dependencies)
Date: Sat, 28 Jan 2023 22:14:08 +0000
Message-ID: <212407.c1407499341@nixpkgs.nixlore.dev>
In-Reply-To: <212407@nixpkgs.nixlore.dev>
References: <212407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212407#issuecomment-1407499341
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please disable the check phases, when there are no tests.

```
drawille> running test
drawille> WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
drawille> running egg_info
drawille> writing drawille.egg-info/PKG-INFO
drawille> writing dependency_links to drawille.egg-info/dependency_links.txt
drawille> writing top-level names to drawille.egg-info/top_level.txt
drawille> reading manifest file 'drawille.egg-info/SOURCES.txt'
drawille> writing manifest file 'drawille.egg-info/SOURCES.txt'
drawille> running build_ext
drawille> 
drawille> ----------------------------------------------------------------------
drawille> Ran 0 tests in 0.000s
drawille> 
drawille> OK
```
