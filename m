From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane_backends: disable parallel install
Date: Sun, 09 Apr 2023 20:30:46 +0000
Message-ID: <225339.c1501207315@nixpkgs.nixlore.dev>
In-Reply-To: <225339@nixpkgs.nixlore.dev>
References: <225339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225339#issuecomment-1501207315
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diffoscope --html report.html --diff-mask 'cb76rxa72qn4pw6c54ha014hh08p3mw9|k05n99qgzjydsy7855asrndss345b2ix' fixed_sane broken_sane
```
https://blitiri.xlumurb.eu/~/report.html

I see no meaningful change, and yet I double checked with nixos-rebuild build-vm that I get a listing with this commit and not without. This makes no sense.
