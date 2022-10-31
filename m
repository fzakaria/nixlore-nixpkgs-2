From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.zstandard: 0.18.0 -> 0.19.0
Date: Mon, 31 Oct 2022 10:40:15 +0000
Message-ID: <198716.c1296902761@nixpkgs.nixlore.dev>
In-Reply-To: <198716@nixpkgs.nixlore.dev>
References: <198716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198716#issuecomment-1296902761
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 198716` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- gallia
- python310Packages.dm-sonnet
- python310Packages.tensorflow-datasets
- python39Packages.dm-sonnet
- python39Packages.tensorflow-datasets
- wapiti

  1 package failed to build:

- python310Packages.apache-beam

  23 packages built:

- acquire (python310Packages.acquire)
- cve-bin-tool
- log4shell-detector
- mitmproxy (python310Packages.mitmproxy)
- mitmproxy2swagger
- python310Packages.dissect
- python310Packages.dissect-target
- python310Packages.fastavro
- python310Packages.hdfs
- python310Packages.uproot
- python310Packages.uproot3
- python310Packages.zstandard
- python39Packages.acquire
- python39Packages.apache-beam
- python39Packages.dissect
- python39Packages.dissect-target
- python39Packages.fastavro
- python39Packages.hdfs
- python39Packages.mitmproxy
- python39Packages.uproot
- python39Packages.uproot3
- python39Packages.zstandard
- visidata

`apache-beam` seems to fail because of `python3.10-scikit-learn-1.1.2` and not related to this PR
