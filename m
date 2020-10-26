From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Mon, 26 Oct 2020 22:59:12 +0000
Message-ID: <101796.r517235684@nixpkgs.nixlore.dev>
In-Reply-To: <101796@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#pullrequestreview-517235684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build on darwin:

Result of `nixpkgs-review pr 101796` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gfm
- tilp2

  5 packages built:

- libticables2
- libticalcs2
- libticonv
- libtifiles2
- tilem
```
builder for '/nix/store/ynmg6ysnlj0bi7z5bs4k0r8n3hbl26da-gfm-1.08.tar.bz2.drv'
failed with exit code 1; last 10 log lines:
0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0                                                                                                              curl: (22) The requested URL returned error: 404 Not Found
trying https://kent.dl.sourceforge.net/sourceforge/gfm/gfm-1.08.tar.bz2
% Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Dload  Upload   Total   Spent    Left  Speed
0   300    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download gfm-1.08.tar.bz2 from any mirror
cannot build derivation '/nix/store/aarinffrgifh34baab8l8sfa0kfai5kp-gfm-1.08.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3rckmylybwxmc1am737f2hig5vh4sggc-tilp2-1.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pnvy2w07j67vjiyc5dgrwj3zp2lsacdx-env.drv': 2 dependencies couldn't be built
```
