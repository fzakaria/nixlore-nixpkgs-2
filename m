From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set major updates
Date: Sun, 07 Jun 2020 16:30:35 +0000
Message-ID: <89723.c640244393@nixpkgs.nixlore.dev>
In-Reply-To: <89723@nixpkgs.nixlore.dev>
References: <89723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89723#issuecomment-640244393
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a `keyring` might need some tender loving care:

```
builder for '/nix/store/0zp5q9zqra8lngiapk1a1abrfi97g991-python3.7-keyring-21.2.1.drv' failed with exit code 1
cannot build derivation '/nix/store/l3rmr6dz94ijvm9iycd4iqhaparywdk5-python3.7-twine-3.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r3bim58y80gq4r9gl1y05m68yd0my6ip-python3.7-python-daemon-2.2.4.drv': 1 dependencies couldn't be built
```

I have some work attempting to nurse `apache-airflow` and `python-daemon` back to health here:
https://github.com/NixOS/nixpkgs/issues/89746
