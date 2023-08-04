From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Timeshift can't create an rsync snapshot. Always 0% progress
Date: Fri, 04 Aug 2023 10:03:30 +0000
Message-ID: <247092.c1665357285@nixpkgs.nixlore.dev>
In-Reply-To: <247092@nixpkgs.nixlore.dev>
References: <247092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247092#issuecomment-1665357285
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please test the above PR, i.e. run the following

```
nix-build -A timeshift https://github.com/NixOS/nixpkgs/archive/43ea14602b3ae363dbe2d9a6b4a0afedbec4eae3.tar.gz
sudo ./result/bin/timeshift-gtk
```
