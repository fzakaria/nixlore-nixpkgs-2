From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unciv: init at 3.12.8
Date: Sun, 21 Jun 2020 18:50:48 +0000
Message-ID: <91123.c647166475@nixpkgs.nixlore.dev>
In-Reply-To: <91123@nixpkgs.nixlore.dev>
References: <91123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91123#issuecomment-647166475
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a request to move a file upon launch but otherwise it launched. I had tried the game on smartphone (impressive IMO) but it's ugly on the computer.
```
.cache/nixpkgs-review/pr-91123 via ❄️  env (IMPURE) took 106ms 
(ins)➜ results/unciv/bin/unciv 
Packing textures - 4ms
mv: replace '/nix/store/yc96jxqx1fdrx51shs8pkrnvcdkr398d-hm_mimeapps.list', overriding mode 0444 (r--r--r--)? n
Loading game basics - 84ms
Loading translation file for English - 26ms
Loading percent complete of languages - 0ms
Loading translation file for English - 6ms
RNG seeded with 1592749152701
Natural Wonders for this game: [Krakatoa]
RNG seeded with 1592749158251
Natural Wonders for this game: [Rock of Gibraltar, Grand Mesa]
    Thread Autosave still running in UncivGame.dispose().
    Thread Thread-22 still running in UncivGame.dispose().
```
