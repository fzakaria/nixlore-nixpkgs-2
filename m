From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Sat, 03 Dec 2022 16:00:34 +0000
Message-ID: <202526.c1336188635@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1336188635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `x86-64-v2` (this PR) should be safe-ish to enable and brings a good performance boost.

Does anyone have a reference about the performance boost?

I looked through threads around OpenSUSE and RHEL, without really finding any interesting measurements ([SPEC](https://jamborm.github.io/spec-2022-07-29-levels/index.html) isn't interesting to me for this purpose).  I fear that the difference for practical workloads might be non-measurable, except some very specific cases.  I mean, performance is about the only positive thing that can come from this PR, right?
