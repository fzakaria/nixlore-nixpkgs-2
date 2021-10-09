From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] Revert "python39: 3.9.6 -> 3.9.7"
Date: Sat, 09 Oct 2021 19:29:55 +0000
Message-ID: <141105.c939350678@nixpkgs.nixlore.dev>
In-Reply-To: <141105@nixpkgs.nixlore.dev>
References: <141105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141105#issuecomment-939350678
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied the patch. Results are as follows:

- aiohttp down from 610 test failures

```
= 47 failed, 2464 passed, 29 skipped, 1 deselected, 3 xfailed in 240.14s (0:04:00) =
```

Still probably best to go with the revert.
