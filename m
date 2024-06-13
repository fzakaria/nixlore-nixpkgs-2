From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RetroArch UI missing icons / looks ugly
Date: Thu, 13 Jun 2024 15:07:06 +0000
Message-ID: <206696.c2165951447@nixpkgs.nixlore.dev>
In-Reply-To: <206696@nixpkgs.nixlore.dev>
References: <206696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206696#issuecomment-2165951447
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada, sorry for asking but can I now pass `retroarch-assets` and `retroarch-joypad-autoconfig` to `retroarch`? I don't want to download them through Online Updater because they are in the repos. Can I override something to use repo's versions?

My (very ugly and manual) setup right now:
```
(retroarch.override {
  settings = {
    assets_directory = "${pkgs.retroarch-assets}/share/retroarch/assets";
    joypad_autoconfig_dir = "${pkgs.retroarch-joypad-autoconfig}/share/libretro/autoconfig";
    libretro_info_path = "${pkgs.libretro-core-info}/share/retroarch/cores";
  };
})
```
