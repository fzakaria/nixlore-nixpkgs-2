From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LanguageClient-neovim languageclient binary not built
Date: Thu, 15 Jul 2021 10:30:41 +0000
Message-ID: <129629.c880584662@nixpkgs.nixlore.dev>
In-Reply-To: <129629@nixpkgs.nixlore.dev>
References: <129629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129629#issuecomment-880584662
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as not-an-error.
The cause of the described was that I had a typo in my config regarding `rnix-lsp`. With that removed and using the latest rev. of nixpkgs (7c9470a0612d0e8f4988206794d1e66f1c6bf680) `/nix/store/8908m30d0y0lj9w6gfhwbxkw764n00c3-LanguageClient-neovim-bin-0.1.161/bin/languageclient` is built.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-19041-Microsoft, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(dkahlenberg): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/hgpq4rk8nlp2bvygy54vn2gyh9gn7svx-nixexprs.tar.xz`
```
