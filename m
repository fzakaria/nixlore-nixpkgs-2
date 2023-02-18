From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.reproject: 0.9.1 -> 0.10.0
Date: Sat, 18 Feb 2023 19:36:47 +0000
Message-ID: <216489.c1435753330@nixpkgs.nixlore.dev>
In-Reply-To: <216489@nixpkgs.nixlore.dev>
References: <216489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216489#issuecomment-1435753330
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests fail for me because they attempt to access the internet:
```
reproject> FAILED build/lib.linux-x86_64-cpython-310/reproject/interpolation/tests/test_core.py::test_blocked_against_single[block_size0-True] - urllib.error.URLError: <urlopen error Unable to open any source! Exceptions...
```
