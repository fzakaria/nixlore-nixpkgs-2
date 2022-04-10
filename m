From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal fails to compile on macos
Date: Sun, 10 Apr 2022 00:34:24 +0000
Message-ID: <164648.c1094148757@nixpkgs.nixlore.dev>
In-Reply-To: <164648@nixpkgs.nixlore.dev>
References: <164648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164648#issuecomment-1094148757
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to dig up a mac and I'm having no issues here with `nixpkgs-21.11-darwin`:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(peter): `"darwin"`
 - channels(root): `"darwin, nixpkgs-21.11pre336782.0a58eebd8ec"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

However with `nixpkgs-unstable` crystal it is indeed broken. Let me see what I can dig out.
