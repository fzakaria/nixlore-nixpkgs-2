From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-bin: input methods do not work
Date: Sun, 12 Mar 2023 12:42:04 +0000
Message-ID: <147989.c1465187292@nixpkgs.nixlore.dev>
In-Reply-To: <147989@nixpkgs.nixlore.dev>
References: <147989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147989#issuecomment-1465187292
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`QT_IM_MODULE=fcitx anki` is working for me using 

```Nix
  i18n.inputMethod = {
    enabled = "fcitx5";
    fcitx5.addons = with pkgs; [ fcitx5-mozc ];
  };
```
