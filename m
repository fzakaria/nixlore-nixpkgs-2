From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: fix `NIX_LDFLAGS` propagation to `ld` wrapper
Date: Mon, 21 Aug 2023 08:34:53 +0000
Message-ID: <250500.c1685894231@nixpkgs.nixlore.dev>
In-Reply-To: <250500@nixpkgs.nixlore.dev>
References: <250500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250500#issuecomment-1685894231
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failures are pre-existing. `radicle-upstream` specifically is broken for a few months:

```
       > searching for dependencies of /nix/store/8p9yb88z7wd4v095bn5qa7bfkxh5z992-git-remote-rad-0.3.0/bin/git-remote-rad
       >     libgcc_s.so.1 -> not found!
       > auto-patchelf: 1 dependencies could not be satisfied
```
