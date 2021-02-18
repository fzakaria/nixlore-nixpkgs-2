From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.astroid: 2.4.2 -> 2.5.0
Date: Thu, 18 Feb 2021 19:19:55 +0000
Message-ID: <112908.c781577232@nixpkgs.nixlore.dev>
In-Reply-To: <112908@nixpkgs.nixlore.dev>
References: <112908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112908#issuecomment-781577232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

home-assistant and hydra-unstable fail because of pylint.
```
builder for '/nix/store/8wpmpz95mfjk0dni2615lbdc5zqg3x58-python3.8-pylint-2.6.2.drv' failed with exit code 1;
setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/pylint-2.6.2/dist /build/pylint-2.6.2
Processing ./pylint-2.6.2-py3-none-any.whl
Requirement already satisfied: isort<6,>=4.2.5 in /nix/store/s5zcphj9zjcq1pfywhd4jnhdg26m60n8-python3.8-isort-5.6.4/lib/python3.8/site-packages (from pylint==2.6.2) (5.6.4)
Requirement already satisfied: mccabe<0.7,>=0.6 in /nix/store/lxmvlrkj6iw53cvcizl13pj7kg1922n5-python3.8-mccabe-0.6.1/lib/python3.8/site-packages (from pylint==2.6.2) (0.6.1)
Requirement already satisfied: toml>=0.7.1 in /nix/store/pi4w43xlpjdgd3prhy6xajzxjv5a8lz2-python3.8-toml-0.10.2/lib/python3.8/site-packages (from pylint==2.6.2) (0.10.2)
ERROR: Could not find a version that satisfies the requirement astroid<2.5,>=2.4.0 (from pylint)                                                                                            ERROR: No matching distribution found for astroid<2.5,>=2.4.0
cannot build derivation '/nix/store/am7x7wanma6l6cgkw0mdnqc2jsk61wfg-python3.8-trio-0.17.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7h0xd0v0qy1ln9y6hc3j16cyw1ik7bgc-python3.8-jeepney-0.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x99jr39mmpafrkq0a05sn789sph9lcb6-python3.8-pytest-trio-0.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/psq4mg96gk33f5wz1lx0akwla44r2m8g-python3.8-httpx-0.16.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jag9m4p0hxwvfssrikfqwryh10hpmqyf-python3.8-secretstorage-3.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y5wvr0c2c5c3kwy55cmf1w0g53j2wlzw-homeassistant-2021.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x3cz8ml6dp7v8sm2xxjih5pz5p88zxpx-python3.8-keyring-21.5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rg7w78lvj4r05rygkqfk5ziv4pz5jb97-python3.8-launchpadlib-1.10.13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ip69k8g13svg3a9g0y69nnnijj09w8i8-python3.8-breezy-3.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xlracj47dm51wa56q4pl9vn47lx67mji-hydra-2020-10-20.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jza91fhl9dnnhxyfvz39nbi51kngrzqz-review-shell.drv': 2 dependencies couldn't be built
```
