From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-ca: 0.18.1 -> 0.18.2
Date: Sun, 06 Mar 2022 22:46:18 +0000
Message-ID: <162504.r901130790@nixpkgs.nixlore.dev>
In-Reply-To: <162504@nixpkgs.nixlore.dev>
References: <162504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162504#pullrequestreview-901130790
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It runs but it does not report its proper version.
```session
$ ./results/step-ca/bin/step-ca -v
Smallstep CA/0000000-dev (linux/amd64)
Release Date: 2022-03-06 22:42 UTC
```

There is [some additional ldflags](https://github.com/smallstep/certificates/blob/v0.18.2/Makefile#L88) to pass to Go build.
