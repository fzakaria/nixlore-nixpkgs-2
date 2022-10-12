From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Racket 8.6 broken on aarch64-darwin
Date: Wed, 12 Oct 2022 15:18:12 +0000
Message-ID: <195086.c1276351211@nixpkgs.nixlore.dev>
In-Reply-To: <195086@nixpkgs.nixlore.dev>
References: <195086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195086#issuecomment-1276351211
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error here with basically the same Nix setup. I’m on an M2 MacBook Air.

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - channels(dpk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

This happens with both `racket` and `racket-minimal`.
