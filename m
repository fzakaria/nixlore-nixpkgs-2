From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firectl: 0.1.0 -> unstable-2022-03-01
Date: Fri, 22 Apr 2022 16:09:09 +0000
Message-ID: <169054.r950305897@nixpkgs.nixlore.dev>
In-Reply-To: <169054@nixpkgs.nixlore.dev>
References: <169054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169054#pullrequestreview-950305897
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes things for me. Reproduce with:

```bash
nix run github:astro/microvm.nix#firecracker-example --override-input nixpkgs github:blakesmith/nixpkgs/firectl_latest
```

Reviewed-by: astro <astro@users.noreply.github.com>
