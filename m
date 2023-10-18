From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pict-rs: 0.4.3 -> 0.4.5
Date: Wed, 18 Oct 2023 14:07:45 +0000
Message-ID: <260716.c1768541451@nixpkgs.nixlore.dev>
In-Reply-To: <260716@nixpkgs.nixlore.dev>
References: <260716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260716#issuecomment-1768541451
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how it happened, but this PR is super busted:

```
fatal: couldn't find remote ref refs/pull/260716/head
```

(I tried to fetch it myself with `git fetch origin refs/pull/260716/head` and `gh pr checkout 260716`, and both failed with that same error message.)
