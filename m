From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kneed: init at 0.8.3
Date: Tue, 16 May 2023 09:26:34 +0000
Message-ID: <232086.c1549314054@nixpkgs.nixlore.dev>
In-Reply-To: <232086@nixpkgs.nixlore.dev>
References: <232086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232086#issuecomment-1549314054
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-review shell explicitly sets PYTHONPATH to 3.11 packages 😕 

```
[nix-shell:~/.cache/nixpkgs-review/pr-232086-1]$ env | grep -E '^PYTHON'
PYTHONNOUSERSITE=1
PYTHONHASHSEED=0
PYTHONPATH=/nix/store/awh1zkxvn3xv3s7ax5m1smj45cy5pp4m-python3.11-kneed-0.8.3/lib/python3.11/site-packages:/nix/store/yj4zv3jnklkmmwzmv72iqvfpnspkwk2k-python3.11-numpy-1.24.2/lib/python3.11/site-packages:/nix/store/r7wqbdnn0af1s1p23n18pxf70crqqakg-python3-3.11.3/lib/python3.11/site-packages:/nix/store/kxjiwi815m4y8i6rhx9mla779qh9xgmq-python3.11-scipy-1.10.1/lib/python3.11/site-packages
```

so it makes sense that python3.10 is broken in that shell
