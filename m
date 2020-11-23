From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09, staging] glibc: fix CVE-2020-6096
Date: Mon, 23 Nov 2020 16:52:38 +0000
Message-ID: <104685.r536664700@nixpkgs.nixlore.dev>
In-Reply-To: <104685@nixpkgs.nixlore.dev>
References: <104685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104685#pullrequestreview-536664700
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The commit message needs some work, I'm sorry if I was not clear enough on what to put in.

I think something like this is more helpful:

```
glibc: fix CVE-2020-6096

Fixes a signed comparison vulnerability in the ARMv7 memcpy and memmove functions.

https://sourceware.org/bugzilla/show_bug.cgi?id=25620

Fixes: CVE-2020-6096
```

Attributes like `Fixes`, `Reviewed-by`, `Tested-by` et al. are usually put at the end of the commit message.
