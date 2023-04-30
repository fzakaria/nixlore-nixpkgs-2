From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Sun, 30 Apr 2023 09:48:17 +0000
Message-ID: <215905.c1528983214@nixpkgs.nixlore.dev>
In-Reply-To: <215905@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#issuecomment-1528983214
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we want to use the ar in the AR env.

After replacing `bintools` with `ar` I get

```
; nix build .#firefoxpwa                                                                       # zsh 
error: Function called without required argument "ar" at /nix/store/dsw0g2mmkjihhvjgk7jb9lvhjnph1wsl-source/pkgs/tools/networking/firefoxpwa/default.nix:9, did you mean "acr", "ag" or "air"?
```
