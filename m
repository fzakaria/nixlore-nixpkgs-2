From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: 2022.1 -> 2022.2
Date: Sat, 26 Mar 2022 10:10:17 +0000
Message-ID: <162897.c1079654988@nixpkgs.nixlore.dev>
In-Reply-To: <162897@nixpkgs.nixlore.dev>
References: <162897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162897#issuecomment-1079654988
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failures `-2+1` compared to [previous update](https://github.com/NixOS/nixpkgs/pull/160866#issuecomment-1046002385):

```
SUMMARY: total=123; passed=121; skipped=0; failed=2; user=573.9s; system=224.6s; maxrss=108556
FAIL: libostree/test-cli-extensions.sh.test (Child process exited with code 1)
FAIL: libostree/test-basic-bare-split-xattrs.sh.test (Child process exited with code 2)
```

Though the two fixed tests appear to have been fixed on master. `basic-bare-split-xattrs` is a new test, opened https://github.com/ostreedev/ostree/issues/2574.
