From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.macaddress: init at 2.0.2
Date: Tue, 25 Jul 2023 15:35:48 +0000
Message-ID: <245403.r1545797540@nixpkgs.nixlore.dev>
In-Reply-To: <245403@nixpkgs.nixlore.dev>
References: <245403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245403#pullrequestreview-1545797540
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:~/.cache/nixpkgs-review/pr-245403]$ python3.10
Python 3.10.12 (main, Jun  6 2023, 22:43:10) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import macaddress
>>> macaddress.EUI48('01-23-45-67-89-ab')
EUI48('01-23-45-67-89-AB')
>>>
```

looks good to me!

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
