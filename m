From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siglo: init at 0.9.9
Date: Fri, 22 Jul 2022 10:19:19 +0000
Message-ID: <182337.c1192419283@nixpkgs.nixlore.dev>
In-Reply-To: <182337@nixpkgs.nixlore.dev>
References: <182337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182337#issuecomment-1192419283
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python39Packages.gatt` fails for me

Fixed:

```shell
$ nix-build -A python37Packages.gatt -A python38Packages.gatt -A siglo
/nix/store/m7gvh82kkwzpci8405mj4lklpxawnwx1-python3.7-gatt-0.2.6
/nix/store/80ggpzxvqmj06niy20mhdc5mzs1idh5s-python3.8-gatt-0.2.6
/nix/store/67xyzzpgcyj59w6qlrbf33qbvqmnqq59-siglo-0.9.9
```
