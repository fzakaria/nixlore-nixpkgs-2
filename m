From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sun, 10 Sep 2023 14:23:27 +0000
Message-ID: <254149.c1712828191@nixpkgs.nixlore.dev>
In-Reply-To: <254149@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#issuecomment-1712828191
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure seems unrelated: I did not touch `maintainers/*`, and `team-list.nix` [fails to evaluate](https://gist.github.com/GrahamcOfBorg/97fe03a14e437cc0b0944255962f722a#file-ofborg-eval-lib-tests-L145-L152):
```
error: undefined variable 'ctheune'

at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-7/maintainers/team-list.nix:300:7:

   299|     members = [
   300|       ctheune
      |       ^
   301|       dpausp
```
