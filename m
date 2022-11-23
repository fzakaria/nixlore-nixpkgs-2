From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-22.05] gitlab: 15.4.4 -> 15.6.0
Date: Wed, 23 Nov 2022 18:43:13 +0000
Message-ID: <202549.c1325508834@nixpkgs.nixlore.dev>
In-Reply-To: <202549@nixpkgs.nixlore.dev>
References: <202549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202549#issuecomment-1325508834
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Nov 23 18:34:12 gitlab gitaly[1263]: time="2022-11-23T18:34:12.780Z" level=error msg="Gitaly shutdown" error="unsupported Git version: \"2.36.2\""
```

Hm, we should keep the git version in sync with the one gitaly likes to see.
