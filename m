From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dbt-core: init at 1.0.0
Date: Sun, 05 Dec 2021 21:52:22 +0000
Message-ID: <146767.c986306891@nixpkgs.nixlore.dev>
In-Reply-To: <146767@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767#issuecomment-986306891
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me on nixos x86_64:

```
builder for '/nix/store/vwqy469lywhw8vkz9s8sgb80lvg383ha-python3.9-dbt-core-0.21.0.drv' failed with exit code 1; last 10 log lines:
  Processing ./autopep8-1.5.7-py2.py3-none-any.whl
  Requirement already satisfied: toml in /nix/store/2ixdjrpazvyr1zr1x8yi566j1rrn4vl0-python3.9-toml-0.10.2/lib/python3.9/site-packages (from autopep8==1.5.7) (0.10.2)
  Requirement already satisfied: pycodestyle>=2.7.0 in /nix/store/b7l7nb3i8gk53dihhs4hixg7hxwxgdsa-python3.9-pycodestyle-2.8.0/lib/python3.9/site-packages (from autopep8==1.5.7) (2.8.0)
  Installing collected packages: autopep8
    Attempting uninstall: autopep8
      Found existing installation: autopep8 1.6.0
      Uninstalling autopep8-1.6.0:
  ERROR: Could not install packages due to an OSError: [Errno 13] Permission denied: '/nix/store/ardhhrlqwrcf7c8kgdpmcwy1pslbzbdj-python3.9-autopep8-1.6.0/bin/autopep8'
  Consider using the `--user` option or check the permissions.

```
