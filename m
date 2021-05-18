From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlab references rustc
Date: Tue, 18 May 2021 13:57:22 +0000
Message-ID: <95568.c843195159@nixpkgs.nixlore.dev>
In-Reply-To: <95568@nixpkgs.nixlore.dev>
References: <95568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95568#issuecomment-843195159
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer a problem with the fix applied in #123414:

https://github.com/NixOS/nixpkgs/pull/123414/files#diff-9b5cf33e6d36fc15bc1e54945cdaf1ac9be1e988bdc6cc91af70df5b1f81d075R31-R36.

```shell
> nix why-depends -f. texlab rustc
'texlab' does not depend on 'rustc'
```
