From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bmake: 20210420 -> 20210621
Date: Mon, 28 Jun 2021 21:18:41 +0000
Message-ID: <128118.c870050471@nixpkgs.nixlore.dev>
In-Reply-To: <128118@nixpkgs.nixlore.dev>
References: <128118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128118#issuecomment-870050471
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
+make: exec(ksh) failed (No such file or directory)
+*** Error code 1 (continuing)
+
+Stop.
+make: stopped in unit-tests
+exit status 1
Failed tests: shell-ksh
*** Error code 1
```

Is this one of those situations where it's being too clever and seeing macos and assuming ksh?
