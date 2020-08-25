From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: Frequent segmentation faults in libappindicator
Date: Tue, 25 Aug 2020 21:56:45 +0000
Message-ID: <96063.c680289482@nixpkgs.nixlore.dev>
In-Reply-To: <96063@nixpkgs.nixlore.dev>
References: <96063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96063#issuecomment-680289482
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please try discord off of master to ensure this works:
```
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz nix-shell -p discord --run Discord
```
