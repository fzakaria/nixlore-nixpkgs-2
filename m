From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: 0.14.3 -> 0.14.5
Date: Wed, 23 Feb 2022 00:05:46 +0000
Message-ID: <161322.c1048328092@nixpkgs.nixlore.dev>
In-Reply-To: <161322@nixpkgs.nixlore.dev>
References: <161322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161322#issuecomment-1048328092
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the ofborg failures:

```
The job running on runner GitHub Actions 4 has exceeded the maximum execution time of 360 minutes.

The operation was canceled.
```

If I'm reading this correctly this is not necessarily and indication of a problem with the PR.  I think ofborg is just saying that the PR causes so much stuff to rebuild that it skipped the check?
