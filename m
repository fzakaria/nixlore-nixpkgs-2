From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthly: 0.5.17 -> 0.5.18
Date: Mon, 19 Jul 2021 22:36:17 +0000
Message-ID: <129719.r710033421@nixpkgs.nixlore.dev>
In-Reply-To: <129719@nixpkgs.nixlore.dev>
References: <129719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129719#pullrequestreview-710033421
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
earthly github.com/earthly/hello-world:main+hello
           buildkitd | Found buildkit daemon as docker container (earthly-buildkitd)
             context | --> git context github.com/earthly/hello-world:main+hello
      busybox:1.32.0 | --> Load metadata linux/amd64
g/e/hello-world:main+base | --> FROM busybox:1.32.0
g/e/hello-world:main+base | [          ] resolve docker.io/library/busybox:1.32.0@sha256:bde48e1751173b709090c2539fdf12d6ba64e88ec7a4301591227ce925f3c678 .[██████████] resolve docker.io/library/busybox:1.32.0@sha256:bde48e1751173b709090c2539fdf12d6ba64e88ec7a4301591227ce925f3c678 ... 100%
g/e/hello-world:main+hello | *cached* --> RUN echo 'Hello, world!'
              output | --> exporting outputs
```

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
