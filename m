From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3hires: init at 2020-05-07
Date: Thu, 14 Jan 2021 12:22:22 +0000
Message-ID: <109315.c760162798@nixpkgs.nixlore.dev>
In-Reply-To: <109315@nixpkgs.nixlore.dev>
References: <109315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109315#issuecomment-760162798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109315` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- quake3hires: log was empty
```
'/nix/store/gbgzzjsy4s03y24l16jf874ndjdyqrhq-source.drv' failed with exit code 1; last 7 log lines:                                                                                                                                                                                                                                                                           trying https://ioquake3.org/files/xcsv_hires.zip                                                                                                                                              % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404
  error: cannot download source from any mirror
cannot build derivation '/nix/store/zg4absbcbzhmvbdsyma3zg5iq4pa54p6-quake3hires-2020-05-07.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w98sg1jhr09lrj4k1f05iw1qbpc1x5mi-env.drv': 1 dependencies couldn't be built
```
