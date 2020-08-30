From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: fix hash mismatch
Date: Sun, 30 Aug 2020 22:31:16 +0000
Message-ID: <96700.c683478793@nixpkgs.nixlore.dev>
In-Reply-To: <96700@nixpkgs.nixlore.dev>
References: <96700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96700#issuecomment-683478793
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tbh I'm somewhat confused. On 6716867eb3e it builds fine:

```
nix-build -A packer.src --check                                                                                                                                                                      [6716867eb3e]
checking outputs of '/nix/store/7jq9z16s2v5lyg6vw447jx6z8bhm1cci-source.drv'...

trying https://github.com/hashicorp/packer/archive/v1.6.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   124  100   124    0     0    427      0 --:--:-- --:--:-- --:--:--   427
100 16.5M    0 16.5M    0     0  1704k      0 --:--:--  0:00:09 --:--:-- 1826k
unpacking source archive /build/v1.6.2.tar.gz
/nix/store/ph8s2jpsl35wwl36ymb7mk0q1c5cmvgg-source
```
