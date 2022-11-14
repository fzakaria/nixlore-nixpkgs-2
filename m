From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perf: add default d3-flame-graph templates for flamegraph script
Date: Mon, 14 Nov 2022 08:00:31 +0000
Message-ID: <198028.c1313238007@nixpkgs.nixlore.dev>
In-Reply-To: <198028@nixpkgs.nixlore.dev>
References: <198028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198028#issuecomment-1313238007
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change broke `linuxPackages_5_4.perf` build as `flamegraph.py` was added only in `linux-5.10`:

```
substitute(): ERROR: file 'tools/perf/scripts/python/flamegraph.py' does not exist
```
