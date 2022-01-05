From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashpay.src: fix sha256
Date: Wed, 05 Jan 2022 13:48:25 +0000
Message-ID: <153560.c1005700324@nixpkgs.nixlore.dev>
In-Reply-To: <153560@nixpkgs.nixlore.dev>
References: <153560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153560#issuecomment-1005700324
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
48c48
< #define GIT_COMMIT_ID "e596762ca22d7"
---
> #define GIT_COMMIT_ID "e596762ca22d"
```
Exactly the same case with #153568 (see also #84312), seems that both are fork of [bitcoin/bitcoin](https://github.com/bitcoin/bitcoin).
