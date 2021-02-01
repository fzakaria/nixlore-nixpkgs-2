From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] universal-ctags: bump to p5.9.20210124.0 from git tags
Date: Mon, 01 Feb 2021 01:41:30 +0000
Message-ID: <111216.c770508834@nixpkgs.nixlore.dev>
In-Reply-To: <111216@nixpkgs.nixlore.dev>
References: <111216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111216#issuecomment-770508834
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, the tests fail in ofborg:

```
Testing lregex-kind-letter
------------------------------------------------------------
stdout                                                      failed (diff: /build/source/Tmain/lregex-kind-letter.d/stdout-diff.txt)
stderr                                                      failed (diff: /build/source/Tmain/lregex-kind-letter.d/stderr-diff.txt)
..
Testing lregex-kind-name
------------------------------------------------------------
stdout                                                      failed (diff: /build/source/Tmain/lregex-kind-name.d/stdout-diff.txt)
stderr                                                      failed (diff: /build/source/Tmain/lregex-kind-name.d/stderr-diff.txt)
```

But pass for me locally (on both aarch64-linux and aarch64-darwin):

```
Testing lregex-kind-letter
------------------------------------------------------------
stdout                                                      passed
stderr                                                      passed
...
Testing lregex-kind-name
------------------------------------------------------------
stdout                                                      passed
stderr                                                      passed
```

How can I debug this?
