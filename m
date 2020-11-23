From: "mkf" <mkf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tibia package has mirror give 503
Date: Mon, 23 Nov 2020 12:28:45 +0000
Message-ID: <82857.c732132269@nixpkgs.nixlore.dev>
In-Reply-To: <82857@nixpkgs.nixlore.dev>
References: <82857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82857#issuecomment-732132269
X-GitHub-Login: mkf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/ng7kzfkkvb4hzajrlhm9x7cmc8s5wana-tibia1090.tgz.drv'...

trying http://static.tibia.com/download/tibia1090.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Transient problem: HTTP error Will retry in 1 seconds. 3 retries
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Transient problem: HTTP error Will retry in 2 seconds. 2 retries
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Transient problem: HTTP error Will retry in 4 seconds. 1 retries
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
error: cannot download tibia1090.tgz from any mirror
builder for '/nix/store/ng7kzfkkvb4hzajrlhm9x7cmc8s5wana-tibia1090.tgz.drv' failed with exit code 1
cannot build derivation '/nix/store/8p4vy465hg22n2gl9g1lcryk81svg41g-tibia-10.90.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8p4vy465hg22n2gl9g1lcryk81svg41g-tibia-10.90.drv' failed
```
