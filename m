From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.35-163 -> 2.35-218
Date: Sat, 19 Nov 2022 16:18:25 +0000
Message-ID: <201805.c1320917345@nixpkgs.nixlore.dev>
In-Reply-To: <201805@nixpkgs.nixlore.dev>
References: <201805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201805#issuecomment-1320917345
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially breaks a few timezone-related tests like `python310Packages.twisted`:

```
twisted.trial.unittest.FailTest: '2006-06-29T23:00:00+0000' != '2006-06-30T00:00:00+0000'
- 2006-06-29T23:00:00+0000
?         ^^ ^^
+ 2006-06-30T00:00:00+0000
?         ^^ ^^
```
