From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.26.0 -> 1.30.0
Date: Mon, 08 Mar 2021 18:34:36 +0000
Message-ID: <115421.c792978240@nixpkgs.nixlore.dev>
In-Reply-To: <115421@nixpkgs.nixlore.dev>
References: <115421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115421#issuecomment-792978240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't build this right now because git is broken on staging:

```
builder for '/nix/store/yamjspq1y07ck9b3wzwn513j46ixwrjf-git-2.30.1.drv' failed with exit code 2; last 10 log lines:                                                                          Test Summary Report                                                                                                                                                                         -------------------                                                                                                                                                                         t5319-multi-pack-index.sh                        (Wstat: 256 Tests: 66 Failed: 1)                                                                                                             Failed test:  11                                                                                                                                                                            Non-zero exit status: 1                                                                                                                                                                   Files=913, Tests=22275, 75 wallclock secs ( 4.76 usr  1.07 sys + 301.60 cusr 362.52 csys = 669.95 CPU)                                                                                      Result: FAIL                                                                                                                                                                                make[1]: *** [Makefile:53: prove] Error 1                                                                                                                                                   make[1]: Leaving directory '/build/git-2.30.1/t'                                                                                                                                            make: *** [Makefile:2811: test] Error 2
```

![image](https://user-images.githubusercontent.com/7258858/110365413-4f82c100-8045-11eb-9c29-65310d65db86.png)
