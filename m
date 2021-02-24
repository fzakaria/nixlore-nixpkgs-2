From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linkerd-unstable contains no binary
Date: Wed, 24 Feb 2021 17:03:40 +0000
Message-ID: <113218.c785225446@nixpkgs.nixlore.dev>
In-Reply-To: <113218@nixpkgs.nixlore.dev>
References: <113218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113218#issuecomment-785225446
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I got stuck on the same error

```
builder for '/nix/store/4z9hk75i4h8k2rvhw4hwm80knaczvw1b-linkerd-2.9.3.drv' failed with exit code 1; last 9 log lines:
  unpacking sources
  unpacking source archive /nix/store/670vn27gxxrdbrk8lkk4vswh3p1wgjfz-source
  source root is source
  patching sources
  configuring
  building
  FATA[0000] open github.com/linkerd/linkerd2/charts: no such file or directory
  exit status 1
  pkg/charts/static/templates.go:1: running "go": exit status 1
cannot build derivation '/nix/store/fpxc62ydqlfd60n0f2f940w7kavji9zw-env.drv': 1 dependencies couldn't be built
```

Will try edge channel.
