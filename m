From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix go runtime dependency
Date: Sun, 05 Feb 2023 02:30:32 +0000
Message-ID: <214659.c1416904576@nixpkgs.nixlore.dev>
In-Reply-To: <214659@nixpkgs.nixlore.dev>
References: <214659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214659#issuecomment-1416904576
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
─❯ nix-store --query --requisites result | rg go
/nix/store/cd96gaj987p7n9kc5y3fm1fcsw774kja-pango-1.50.12

─❯ nix-store --query --requisites result-kitten | rg go

─❯
```
