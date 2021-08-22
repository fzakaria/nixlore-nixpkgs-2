From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.15.0 -> 0.16.0
Date: Sun, 22 Aug 2021 07:07:53 +0000
Message-ID: <135158.r735546451@nixpkgs.nixlore.dev>
In-Reply-To: <135158@nixpkgs.nixlore.dev>
References: <135158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135158#pullrequestreview-735546451
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135158#issuecomment-903224505)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135158]$ ./results/grype/bin/grype -h

Supports the following image sources:
    grype yourrepo/yourimage:tag     defaults to using images from a Docker daemon
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
