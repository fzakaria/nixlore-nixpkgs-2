From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice does not get some fonts including WQY ZenHei
Date: Fri, 31 Jul 2020 19:30:26 +0000
Message-ID: <93396.c667314037@nixpkgs.nixlore.dev>
In-Reply-To: <93396@nixpkgs.nixlore.dev>
References: <93396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93396#issuecomment-667314037
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. install wqy_zenhei.

How did you install wqy_zenheI? Did you add it to `fonts.fonts` in `/etc/nixos/configuration.nix`, or try to install it in some other way (e.g. by putting it in `environment.systemPackages` or using `nix-env` or `nix-shell`)?

I added it to my `/etc/nixos/configuration.nix` like this:
```
  fonts.fonts = with pkgs; [
    wqy_zenhei
  ];
```
Libreoffice is already in my `environment.systemPackages`. After running `nixos-rebuild switch`, libreoffice (I tested Writer) has three variants, "WenQuanYi Zen Hei", "WenQuanYi Zen Hei Mono", and "WenQuanYi Zen Hei Sharp".
