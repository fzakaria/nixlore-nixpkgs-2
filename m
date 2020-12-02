From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: allow to be built on remote builder
Date: Wed, 02 Dec 2020 09:33:53 +0000
Message-ID: <105675.c737109717@nixpkgs.nixlore.dev>
In-Reply-To: <105675@nixpkgs.nixlore.dev>
References: <105675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105675#issuecomment-737109717
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with

```
$ nix-build -A linux_ayufan_5_9 --system 'aarch64-linux' -j 0
```

in https://github.com/Mic92/nur-packages/
