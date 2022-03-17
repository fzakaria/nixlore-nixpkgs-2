From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] driftctl: 0.23.0 -> 0.23.2
Date: Thu, 17 Mar 2022 14:54:22 +0000
Message-ID: <164603.c1070975143@nixpkgs.nixlore.dev>
In-Reply-To: <164603@nixpkgs.nixlore.dev>
References: <164603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164603#issuecomment-1070975143
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/jk/.cache/nixpkgs-review/pr-164603/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
driftctl (0.23.0 → 0.23.2)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/jk/.cache/nixpkgs-review/pr-164603/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/164603

1 package built:
driftctl

Posting result comment on https://github.com/NixOS/nixpkgs/pull/164603
```

ran nixpkgs-review but it can't comment using the API right now
