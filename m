From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error when setting console keymap to fr-bepo
Date: Sun, 24 Jul 2022 12:20:05 +0000
Message-ID: <182631.c1193307060@nixpkgs.nixlore.dev>
In-Reply-To: <182631@nixpkgs.nixlore.dev>
References: <182631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182631#issuecomment-1193307060
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires X to be enabled to be triggered, here is a new minimal configuration that could be used to replicate the bug

```
  boot.loader.systemd-boot.enable = true;
  i18n.defaultLocale = "en_US.utf8";
  console.keyMap = "fr-bepo";
  services.xserver.enable = true;
  services.xserver.displayManager.sddm.enable = true;
```

(this is my full configuration.nix triggering this)
