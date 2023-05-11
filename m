From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: nightly 1873 -> 1907, canary 2440 -> 2484
Date: Thu, 11 May 2023 14:24:28 +0000
Message-ID: <225744.c1544081214@nixpkgs.nixlore.dev>
In-Reply-To: <225744@nixpkgs.nixlore.dev>
References: <225744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225744#issuecomment-1544081214
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same `compat-list`. New hash, who dis?
```
trying https://web.archive.org/web/20230428030454/https://api.citra-emu.org/gamedb/
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
remote: Enumerating objects: 2046, done.
remote: Counting objects: 100% (2046/2046), done.
100 13356    0 13356    0     0  36446      0 --:--:-- --:--:-- --:--:-- 36392
error: hash mismatch in fixed-output derivation '/nix/store/7frsxj6gr92mala5zymmzzs5xx5fpacl-citra-compat-list.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-iOMzlvQznLTFdo6MqL60N0ON6HlrWZEe1srWtYLi5m4=
```
