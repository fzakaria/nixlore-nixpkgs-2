From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tippecanoe: 1.35.0 -> 1.36.0
Date: Mon, 31 Aug 2020 18:04:45 +0000
Message-ID: <96409.c683938650@nixpkgs.nixlore.dev>
In-Reply-To: <96409@nixpkgs.nixlore.dev>
References: <96409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96409#issuecomment-683938650
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WFM on macos 10.14. Wondering what the aarch64 failure is about though.

```
tests/coalesce-tract/out/-P_--coalesce_--reorder_-z11_-Z11_-y_STATEFP10_-y_COUNTYFP10_-l_merged.json.check.out tests/coalesce-tract/out/-P_--coalesce_--reorder_-z11_-Z11_-y_STATEFP10_-y_COUNTYFP10_-l_merged.json differ: char 5105, line 34
make: *** [Makefile:94: tests/coalesce-tract/out/-P_--coalesce_--reorder_-z11_-Z11_-y_STATEFP10_-y_COUNTYFP10_-l_merged.json.check] Error 1
make: *** Waiting for unfinished jobs....
```

@ofborg build tippecanoe
