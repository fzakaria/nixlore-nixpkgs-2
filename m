From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops not installable
Date: Sat, 12 Dec 2020 17:47:00 +0000
Message-ID: <106275.c743790876@nixpkgs.nixlore.dev>
In-Reply-To: <106275@nixpkgs.nixlore.dev>
References: <106275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106275#issuecomment-743790876
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error build nixops on the master branch:
```
builder for '/nix/store/3b4d1lhdyyc8b0r62kaihpychwx9n7f6-python2.7-pyOpenSSL-20.0.0.drv' failed with exit code 1; last 10 log lines:
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/pyOpenSSL-20.0.0/dist /build/pyOpenSSL-20.0.0
  DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support in pip can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support pip 21.0 will remove support for this functionality.
  Processing ./pyOpenSSL-20.0.0-py2.py3-none-any.whl
  Requirement already satisfied: six>=1.5.2 in /nix/store/fx5mv7qnfn0p3lcgiisv1wl4xhqzdl63-python2.7-six-1.15.0/lib/python2.7/site-packages (from pyOpenSSL==20.0.0) (1.15.0)
  ERROR: Could not find a version that satisfies the requirement cryptography>=3.2 (from pyOpenSSL==20.0.0) (from versions: none)
  ERROR: No matching distribution found for cryptography>=3.2 (from pyOpenSSL==20.0.0)
cannot build derivation '/nix/store/vf1i3sbgsfdx6444324cgj0xij6s2792-python2.7-urllib3-1.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7mm0k64iz89najrkvmf436pc7kfxji6x-python2.7-botocore-1.19.31.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nz6x49kf1578qa39yj6yjfrc5395zpsw-python2.7-requests-2.25.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s90grckrhbqgsbq77399blgkzj8v5206-python2.7-adal-1.2.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ib8y0zasglmfcshpd4ny4qrzab208xqa-python2.7-apache-libcloud-2.8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mpz7c26ihbqwxg6kzsk9f8dvia0wb7p5-python2.7-boto-2.49.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s97gdj3i0chp4mwbvh3y2b1dc44fbvjj-python2.7-boto3-1.16.31.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wb2y341gv71qafffiidd31496n08p1zn-python2.7-datadog-0.39.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wql7yicbma09vw5w74s2rq7hjw7ir78a-python2.7-python-digitalocean-1.15.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jq5qab8m7j8kq24bmnra4p5av7s72and-nixops-1.7.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/jq5qab8m7j8kq24bmnra4p5av7s72and-nixops-1.7.drv' failed

```
