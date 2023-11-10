From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-23 -> 2.38-27
Date: Fri, 10 Nov 2023 20:15:03 +0000
Message-ID: <258972.c1806375964@nixpkgs.nixlore.dev>
In-Reply-To: <258972@nixpkgs.nixlore.dev>
References: <258972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258972#issuecomment-1806375964
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to reproduce the same `2.38-master.patch.gz` as @edef1c, but for some reason mine does have a slightly different format (Author and Date, instead of Author[Date] and Commit[Date] fields), but the patch contents are the same.

That sounds like `--format=full` vs `--format=fuller`.
