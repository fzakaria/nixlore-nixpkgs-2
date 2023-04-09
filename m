From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fira: remove Fira Mono
Date: Sun, 09 Apr 2023 17:57:05 +0000
Message-ID: <222714.c1501180898@nixpkgs.nixlore.dev>
In-Reply-To: <222714@nixpkgs.nixlore.dev>
References: <222714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222714#issuecomment-1501180898
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into this as well.
```
building '/nix/store/g4yip9z58721xxcb196yzvjl1h6l019p-system-fonts.drv'...
warning: different permissions in `/nix/store/z6f505d9gb9228npm1mnykdr3a10j2an-fira-4.202/share/fonts/opentype/FiraMono-Bold.otf' and `/nix/store/l2y2djl6jail954c9rfjl4n6zahmkg5d-fira-mono-4.202/share/fonts/opentype/FiraMono-Bold.otf': 0555 <-> 0444 at /nix/store/by3lmvq7ldg20ivmad96p6kzb9pwb8bs-builder.pl line 103.
error: collision between `/nix/store/l2y2djl6jail954c9rfjl4n6zahmkg5d-fira-mono-4.202/share/fonts/opentype/FiraMono-Bold.otf' and `/nix/store/z6f505d9gb9228npm1mnykdr3a10j2an-fira-4.202/share/fonts/opentype/FiraMono-Bold.otf'
error: builder for '/nix/store/g4yip9z58721xxcb196yzvjl1h6l019p-system-fonts.drv' failed with exit code 2
```
I've disabled fira fonts in my `configuration.nix` file for now.
