From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.psycopg: disable timing sensitive information
Date: Tue, 31 Jan 2023 15:02:42 +0000
Message-ID: <213786.c1410522719@nixpkgs.nixlore.dev>
In-Reply-To: <213786@nixpkgs.nixlore.dev>
References: <213786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213786#issuecomment-1410522719
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you show me a trace that I can submit upstream? That should really be part of the reasoning given in the commit and PR description.

Also, which of these two tests is racy?

```
tests/pool/test_sched.py
129:def test_first_task_rescheduling():

tests/pool/test_sched_async.py
130:async def test_first_task_rescheduling():
