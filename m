From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ioztat: 1.1.0 -> 2.0.1
Date: Sun, 06 Mar 2022 17:18:09 +0000
Message-ID: <162735.r901100419@nixpkgs.nixlore.dev>
In-Reply-To: <162735@nixpkgs.nixlore.dev>
References: <162735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162735#pullrequestreview-901100419
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The installed command is not executable

```session
$ ls -lh ./results/ioztat/bin/
total 36K
-r--r--r-- 1 root root 33K janv.  1  1970 ioztat
```

The custom installPhase should probably be reworked.
