From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snow: init at 20130616
Date: Tue, 27 Oct 2020 09:27:50 +0000
Message-ID: <101831.r517495128@nixpkgs.nixlore.dev>
In-Reply-To: <101831@nixpkgs.nixlore.dev>
References: <101831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101831#pullrequestreview-517495128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does not build for me:

```
builder for '/nix/store/jvc3648wyx7fpafk0dc12crzlm5zn4yz-snow-20130616.tar.gz.drv' failed with exit code 1; last 7 log lines:

  trying http://www.darkside.com.au/snow/snow-20130616.tar.gz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
  curl: (22) The requested URL returned error: 406 Not Acceptable
  error: cannot download snow-20130616.tar.gz from any mirror
cannot build derivation '/nix/store/f717a79a5wrzjqkpqbgpkw4sskq64cxy-snow-20130616.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/schca705lbk8ilc3lbbp8jlb60n1q4yr-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/schca705lbk8ilc3lbbp8jlb60n1q4yr-env.drv' failed
```
