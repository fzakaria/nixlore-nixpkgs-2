From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cpython: 3.9.6 -> 3.9.7; 3.8.11 -> 3.8.12; 3.7.11-> 3.7.12; 3.6.14 -> 3.6.15; 3.10.0-rc1 -> 3.10.0
Date: Wed, 08 Sep 2021 14:03:44 +0000
Message-ID: <136254.c915268638@nixpkgs.nixlore.dev>
In-Reply-To: <136254@nixpkgs.nixlore.dev>
References: <136254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136254#issuecomment-915268638
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By merging this PR - the following issue (on macOS Big Sur) will be resolved: https://github.com/NixOS/nixpkgs/issues/105038

> [bpo-44689](https://bugs.python.org/issue44689): ctypes.util.find_library() now works correctly on macOS 11 Big Sur even if Python is built on an older version of macOS. Previously, when built on older macOS systems, find_library was not able to find macOS system libraries when running on Big Sur due to changes in how system libraries are stored.

Both Python 3.8.12 and Python 3.9.7 contain this patch (https://github.com/python/cpython/pull/27251).
