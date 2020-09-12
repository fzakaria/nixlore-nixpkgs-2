From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: enable videoio on darwin
Date: Sat, 12 Sep 2020 02:22:46 +0000
Message-ID: <97633.c691385403@nixpkgs.nixlore.dev>
In-Reply-To: <97633@nixpkgs.nixlore.dev>
References: <97633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97633#issuecomment-691385403
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jeff-hykin There are a lot of ways to test this PR. You might want to look into [nixpkgs-review](https://github.com/Mic92/nixpkgs-review)

cd to your local checkout of nixpkgs, and run the following command to test:

```
nixpkgs-review pr --checkout commit  97633 -p opencv4 -p python3Packages.opencv4
```

You can also just run the following to get a nix-shell with the package available:

```
nix-shell -I nixpkgs=https://github.com/marsam/nixpkgs/archive/1966a0a4e1c1e07991406e3b90e3b088df252aea.tar.gz -p opencv4 python3Packages.opencv4
```
