From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.flake8-future-import: fix build
Date: Sat, 13 Nov 2021 20:20:26 +0000
Message-ID: <144650.c968130338@nixpkgs.nixlore.dev>
In-Reply-To: <144650@nixpkgs.nixlore.dev>
References: <144650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144650#issuecomment-968130338
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi When I build from current master it simply pulls `/nix/store/2743gl0snph4z967yi1kqvaaiqp75cg6-python3.9-pytest-flake8-1.0.7` from the binary cache.

```
> nix-prefetch-url https://github.com/tholo/pytest-flake8/commit/eda4ef74c0f25b856fe282742ea206b21e94c24c.patch
[0.0 MiB DL]
path is '/nix/store/2h9wk9cicphjzpbpg0pp3za25mq5l4dw-eda4ef74c0f25b856fe282742ea206b21e94c24c.patch'
001ciy19dhsqa88rhb2b51g5sb0k4s3pz0zk2a191rnib65ll07x
```
