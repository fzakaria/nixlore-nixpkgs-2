From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-22.05] nixos: add mysql/mariadb user authentication module
Date: Tue, 01 Nov 2022 16:10:43 +0000
Message-ID: <198984.c1298769426@nixpkgs.nixlore.dev>
In-Reply-To: <198984@nixpkgs.nixlore.dev>
References: <198984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198984#issuecomment-1298769426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit much to backport for my liking especially when the next release is right around the corner.`

```
error: undefined variable 'netali'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-5/pkgs/os-specific/linux/libnss-mysql/default.nix:28:39:

           27|     platforms = platforms.linux;
           28|     maintainers = with maintainers; [ netali ];
             |                                       ^
           29|   };
```
