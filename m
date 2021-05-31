From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't launch discord from rofi
Date: Mon, 31 May 2021 17:56:51 +0000
Message-ID: <124965.c851617918@nixpkgs.nixlore.dev>
In-Reply-To: <124965@nixpkgs.nixlore.dev>
References: <124965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124965#issuecomment-851617918
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ls -al /run/current-system/sw/share/icons/Adwaita/16x16/status/image-missing.png 
-r--r--r-- 1 root root 565 Jan  1  1970 /run/current-system/sw/share/icons/Adwaita/16x16/status/image-missing.png
$ ls -al $(realpath /run/current-system/sw/share/icons/Adwaita/16x16/status/image-missing.png)
-r--r--r-- 1 root root 565 Jan  1  1970 /nix/store/56cx3n870044hwsxa08xa2a9q9zqzaw5-adwaita-icon-theme-3.36.1/share/icons/Adwaita/16x16/status/image-missing.png
```

That seems to be the same on my system, and I just did a `nix run nixpkgs/nixos-20.09#rofi --show run` and started discord, which also worked fine.
