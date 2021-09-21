From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.8
Date: Tue, 21 Sep 2021 07:14:43 +0000
Message-ID: <134913.c923705220@nixpkgs.nixlore.dev>
In-Reply-To: <134913@nixpkgs.nixlore.dev>
References: <134913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134913#issuecomment-923705220
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least `EmptyEpsilon` seems to have regressed since this commit and fails to find `-lglm`: https://hydra.nixos.org/build/153551301

```
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: cannot find -lglm
```
