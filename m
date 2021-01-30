From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] glibc: 2.31 -> 2.31-74 (CVE-2019-25013 CVE-2020-29562 CVE-2021-3326)
Date: Sat, 30 Jan 2021 19:46:30 +0000
Message-ID: <109123.c770270645@nixpkgs.nixlore.dev>
In-Reply-To: <109123@nixpkgs.nixlore.dev>
References: <109123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109123#issuecomment-770270645
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this should go along with #111020.

The staging build has completed, so I'd prefer to merge #111020 and add this to the next batch. `staging-20.09` should cycle quickly because it is not as "experimental" as `master`'s `staging`.
If we can't merge #111020, we can't deliver this PR either. Next cycle will be short afaic.
