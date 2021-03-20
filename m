From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.digi-xbee: 1.3.0 -> 1.4.0
Date: Sat, 20 Mar 2021 07:45:24 +0000
Message-ID: <116828.r616892245@nixpkgs.nixlore.dev>
In-Reply-To: <116828@nixpkgs.nixlore.dev>
References: <116828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116828#pullrequestreview-616892245
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116828#issuecomment-803266157)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...[nix-shell:~/.cache/nixpkgs-review/pr-116828/results/python38Packages.digi-xbee/lib/python3.8/site-packages/digi]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import xbee
>>> xbee.__version__
'1.4.0'
```

Update looks good to me besides the typo.
