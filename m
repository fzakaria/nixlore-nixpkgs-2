From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.texlive.fixedHashes: init
Date: Sun, 13 Aug 2023 19:23:05 +0000
Message-ID: <248746.c1676442114@nixpkgs.nixlore.dev>
In-Reply-To: <248746@nixpkgs.nixlore.dev>
References: <248746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248746#issuecomment-1676442114
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/hpwypzd9jm8ls3ary9kmdngwyl02ysy0-texlive-test-license.drv' failed with exit code 1;
       last 10 log lines:
       >
       > license info for scheme-infraonly is incorrect! Note that order is enforced.
       > saved: [ gpl2 lgpl21 ]
       > correct: [ lgpl21 ]
       >
       >
       > license info for scheme-minimal is incorrect! Note that order is enforced.
       > saved: [ free gpl1Only gpl2 gpl2Plus knuth lgpl21 lppl1 lppl13c mit ofl publicDomain ]
       > correct: [ free gpl1Only gpl2Plus knuth lgpl21 lppl1 lppl13c mit ofl publicDomain ]
       >
```
