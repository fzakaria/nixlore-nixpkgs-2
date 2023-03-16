From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: migrate to wxGTK32
Date: Thu, 16 Mar 2023 01:42:55 +0000
Message-ID: <221335.c1471150762@nixpkgs.nixlore.dev>
In-Reply-To: <221335@nixpkgs.nixlore.dev>
References: <221335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221335#issuecomment-1471150762
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 221335` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- radiotray-ng

Build worked OK. I tried running it and got this error:
```
[nix-shell:~/.cache/nixpkgs-review/pr-221335]$ results/radiotray-ng/bin/radiotray-ng
[2023-03-15 21:42:14.687401] [0x00007ffff2e0f5c0] [error]   (config.cpp:45) - Failed to load: /home/gabriel/.config/radiotray-ng/radiotray-ng.json : No such file or directory
[2023-03-15 21:42:14.687542] [0x00007ffff2e0f5c0] [debug]   (config.cpp:55) - saving: /home/gabriel/.config/radiotray-ng/radiotray-ng.json
terminate called after throwing an instance of 'std::runtime_error'
  what():  locale::facet::_S_create_c_locale name not valid
Aborted (core dumped)
```
