From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fs: fix tests on darwin
Date: Fri, 25 Sep 2020 19:24:50 +0000
Message-ID: <98619.c699111615@nixpkgs.nixlore.dev>
In-Reply-To: <98619@nixpkgs.nixlore.dev>
References: <98619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98619#issuecomment-699111615
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running macos 10.14, I have a suspicion that `tests/test_tarfs.py::TestWriteGZippedTarFS::test_getinfo` may be flakey. I got a single failure on `python37Packages.fs` but afterwards it built fine. Unfortunately I didn't get a full log for the failed build (all I can say is it was an `AssertionError`) because I expected to be able to reproduce it.
