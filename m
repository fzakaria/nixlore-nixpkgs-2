From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: missing 'newuidmap' dependency
Date: Wed, 08 Feb 2023 17:53:23 +0000
Message-ID: <215332.c1423017130@nixpkgs.nixlore.dev>
In-Reply-To: <215332@nixpkgs.nixlore.dev>
References: <215332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215332#issuecomment-1423017130
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly running the following outputs the same error as `podman.service`:

```console
$ podman system migrate
ERRO[0000] running `/nix/store/x11m9ia6abm3ghj74911xy0vfbz9fwa7-shadow-4.11.1/bin/newuidmap 34729 0 1000 1 1 100000 65536`: newuidmap: write to uid_map failed: Operation not permitted
Error: cannot set up namespace using "/nix/store/x11m9ia6abm3ghj74911xy0vfbz9fwa7-shadow-4.11.1/bin/newuidmap": should have setuid or have filecaps setuid: exit status 1
```
