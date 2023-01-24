From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.mpi4py` fails tests with segfault on unstable
Date: Tue, 24 Jan 2023 16:29:06 +0000
Message-ID: <212220.c1402232438@nixpkgs.nixlore.dev>
In-Reply-To: <212220@nixpkgs.nixlore.dev>
References: <212220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212220#issuecomment-1402232438
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that there are at least two problems: the segfault in the `mpi4py` test and the hanging test.
I suggest reverting the `libfabric` upgrade back to version `1.15.1` for now.
Maybe @bzizou has an idea or wants to report the issue upstream?
