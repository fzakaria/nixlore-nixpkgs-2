From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Fri, 27 Jan 2023 09:57:44 +0000
Message-ID: <212930.c1406274167@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1406274167
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you consider aria as an alternative? It seems to be have a more lightweight closure…

```text
$ nix path-info -Sh nixpkgs#aria2 nixpkgs#transmission
/nix/store/b6c7s0yi07qqrl2izdmrdq42vca6p63s-aria2-1.36.0-man 	 132.8K
/nix/store/g2c7rp7rw7gxklylc7mpjxg2vjgv4f3d-aria2-1.36.0-bin 	  53.2M
/nix/store/slzbs5wkp98djcmi2wpwdp2lr2md21p1-transmission-3.00	 183.5M
```
