From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.janus: 0.5.0 -> 0.6.0
Date: Fri, 27 Nov 2020 13:56:57 +0000
Message-ID: <100760.c734847311@nixpkgs.nixlore.dev>
In-Reply-To: <100760@nixpkgs.nixlore.dev>
References: <100760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100760#issuecomment-734847311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  Processing ./datasette-0.46-py3-none-any.whl
  Requirement already satisfied: uvicorn in /nix/store/4y22snkzrx19g2vcn8hcl59pb6cnkpvb-python3.7-uvicorn-0.11.5/lib/python3.7/site-packages (from datasette==0.46) (0.11.5)
  Requirement already satisfied: asgi-csrf>=0.6 in /nix/store/y8d0ib0ii79mxh0416i4187s8pf41r59-python3.7-asgi-csrf-0.7.1/lib/python3.7/site-packages (from datasette==0.46) (0.7.1)
  Requirement already satisfied: mergedeep<1.4.0,>=1.1.1 in /nix/store/4xa51ywd5l0xyk420hmbbg6g6aknx8wd-python3.7-mergedeep-1.3.0/lib/python3.7/site-packages (from datasette==0.46) (1.3.0)  Requirement already satisfied: Jinja2<2.12.0,>=2.10.3 in /nix/store/clqg7xjwx0a90x6z8ilj0w7rg8p9ijy1-python3.7-Jinja2-2.11.2/lib/python3.7/site-packages (from datasette==0.46) (2.11.2)
  Requirement already satisfied: click in /nix/store/ywihhcx51bp3vchv87v8c5v7m7lm3f0i-python3.7-click-7.1.2/lib/python3.7/site-packages (from datasette==0.46) (7.1.2)
  Requirement already satisfied: aiofiles<0.6,>=0.4 in /nix/store/hvj26yd8f2lpqpk0mbs6xc97wsgsk6vv-python3.7-aiofiles-0.5.0/lib/python3.7/site-packages (from datasette==0.46) (0.5.0)
  ERROR: Could not find a version that satisfies the requirement janus<0.6,>=0.4 (from datasette==0.46) (from versions: none)
  ERROR: No matching distribution found for janus<0.6,>=0.4 (from datasette==0.46)
builder for '/nix/store/gkfmlma0dxw13zb2pg3km6nz5zzy0a31-python3.8-datasette-0.46.drv' failed with exit code 1; last 10 log lines:
  Requirement already satisfied: pint in /nix/store/yddmw7iwpzx8g485lyyma6bmjp3gykz5-python3.8-pint-0.14/lib/python3.8/site-packages (from datasette==0.46) (0.14)
  Requirement already satisfied: click-default-group in /nix/store/4cwf51xkfl1874kxn82h0bgz87bapzw4-python3.8-click-default-group-1.2.2/lib/python3.8/site-packages (from datasette==0.46) (1.2.2)
  Requirement already satisfied: Jinja2<2.12.0,>=2.10.3 in /nix/store/30fs2rcjszy2f0ymnm4m41c6r0c20110-python3.8-Jinja2-2.11.2/lib/python3.8/site-packages (from datasette==0.46) (2.11.2)
  Requirement already satisfied: mergedeep<1.4.0,>=1.1.1 in /nix/store/f5rabr9r04g8058dl01l5dly5gdwkkqs-python3.8-mergedeep-1.3.0/lib/python3.8/site-packages (from datasette==0.46) (1.3.0)  Requirement already satisfied: itsdangerous~=1.1 in /nix/store/2cqwybdwn6qhb6aqjcgmjw1gp3zv5xp1-python3.8-itsdangerous-1.1.0/lib/python3.8/site-packages (from datasette==0.46) (1.1.0)
  Requirement already satisfied: uvicorn in /nix/store/kzqkbscwifa4fnkxw131yw8pkfyppw67-python3.8-uvicorn-0.11.5/lib/python3.8/site-packages (from datasette==0.46) (0.11.5)
  Requirement already satisfied: aiofiles<0.6,>=0.4 in /nix/store/72zngqcsmzq46lvl5nx1danqv8qrfppl-python3.8-aiofiles-0.5.0/lib/python3.8/site-packages (from datasette==0.46) (0.5.0)
  Requirement already satisfied: PyYAML in /nix/store/2a8chkkhm9s2a4vdfn1ffaw56lgvms6k-python3.8-PyYAML-5.3.1/lib/python3.8/site-packages (from datasette==0.46) (5.3.1)
  ERROR: Could not find a version that satisfies the requirement janus<0.6,>=0.4 (from datasette==0.46) (from versions: none)
  ERROR: No matching distribution found for janus<0.6,>=0.4 (from datasette==0.46)
cannot build derivation '/nix/store/gmh3g5nxxyl40f7xgnjikg435yz7kals-env.drv': 2 dependencies couldn't be built
```
