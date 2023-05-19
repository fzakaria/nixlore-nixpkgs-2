From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdt-language-server crashes on startup
Date: Fri, 19 May 2023 17:18:05 +0000
Message-ID: <232822.c1554995457@nixpkgs.nixlore.dev>
In-Reply-To: <232822@nixpkgs.nixlore.dev>
References: <232822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232822#issuecomment-1554995457
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried using Neovim with [nvim-jdtls](https://github.com/mfussenegger/nvim-jdtls), and it immediately crashes on startup:

![image](https://github.com/NixOS/nixpkgs/assets/48545987/3597ddf8-baab-4b0f-be47-b5b75a5e4d14)

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.28, NixOS, 23.05 (Stoat), 23.05.20230517.e6e3899`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(kylec): `""`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Trying to run it directly from the terminal yields a similar error to WhiteBlackGoose's.
