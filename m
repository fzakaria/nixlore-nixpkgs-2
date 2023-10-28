From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hybrid-bar: init at 0.4.9
Date: Sat, 28 Oct 2023 07:05:08 +0000
Message-ID: <200208.c1783727882@nixpkgs.nixlore.dev>
In-Reply-To: <200208@nixpkgs.nixlore.dev>
References: <200208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200208#issuecomment-1783727882
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is close to being ready to merge.

If the remaining problem is failing tests on aarch64-linux, consider raising that with upstream, or doing something like:

```
    doCheck = !stdenv.isAarch64;
```
