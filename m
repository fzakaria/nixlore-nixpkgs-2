From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge-XT: 1.0.1 -> 1.1.0
Date: Mon, 15 Aug 2022 13:38:33 +0000
Message-ID: <185400.c1215025017@nixpkgs.nixlore.dev>
In-Reply-To: <185400@nixpkgs.nixlore.dev>
References: <185400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185400#issuecomment-1215025017
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hogs 100% of a CPU when I start it, and ignores ^C

I get the same when I run:
```
nixpkgs-review pr 185400
 ./results/surge-XT/bin/Surge\ XT
```
When I build this from the [current unsstable commit](https://github.com/NixOS/nixpkgs/commit/e105167e98817ba9fe079c6c3c544c6ef188e276), I get a working Surge XT 1.1.0.

So either something in master changed between the above commit and now, or ``nixpkgs-review`` causes the issue.
How did you build?
