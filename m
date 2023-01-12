From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 12 Jan 2023 02:05:20 +0000
Message-ID: <209870.c1379718900@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1379718900
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64` builds with `gcc11` at 4d5bc7dabfbe1f8758559390e373b91dda9d401e:

```
nix build -f . -L stdenv --argstr system aarch64-linux
```

OfBorg CI will still fail because of `dejagnu`.  I'm testing a fix for that.
