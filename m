From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineStaging: fix mingwSupport
Date: Wed, 30 Dec 2020 17:02:08 +0000
Message-ID: <107916.c752691088@nixpkgs.nixlore.dev>
In-Reply-To: <107916@nixpkgs.nixlore.dev>
References: <107916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107916#issuecomment-752691088
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I just launched it from Lutris with this configuration:
```
game:
  exe: /home/kira/Games/wow/drive_c/Program Files (x86)/World of Warcraft/_retail_/Wow.exe
  prefix: /home/kira/Games/wow
system: {}
wine:
  custom_wine_path: /nix/store/wa8sp6dqnh63yr50d2dc3qnfcsqw9xx4-wine-wow-5.22-staging/bin/wine
```
I'm also using amdgpu on wayland (specifically with sway & an RX 590)
