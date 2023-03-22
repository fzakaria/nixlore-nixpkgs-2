From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide-bin: init at 0.10.3
Date: Wed, 22 Mar 2023 01:46:06 +0000
Message-ID: <222451.r1351607268@nixpkgs.nixlore.dev>
In-Reply-To: <222451@nixpkgs.nixlore.dev>
References: <222451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222451#pullrequestreview-1351607268
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this error when trying to build it

```console
/nix/store/klq9rrif8ip29d338wwmbpvl3qk1lwp9-stdenv-darwin/setup: line 1604: /usr/bin/hdiutil: Operation not permitted
```

> The [`neovide`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/neovim/neovide/default.nix) package cannot be used as a MacOS application and cannot be added to "Home Manager Apps" managed by `nix-darwin`.

Wouldn't it make more sense to fix `neovide` instead?
