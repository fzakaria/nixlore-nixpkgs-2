From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxdomain: init at 1.0.1
Date: Tue, 27 Oct 2020 22:42:43 +0000
Message-ID: <101669.c717583402@nixpkgs.nixlore.dev>
In-Reply-To: <101669@nixpkgs.nixlore.dev>
References: <101669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101669#issuecomment-717583402
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I am "the upstream", so I did just that and verified it works:

```console
$ nix-shell -I nixpkgs=$PWD -p nxdomain --command 'nxdomain --help'
usage: nxdomain [-h] --out OUT --format {bind,dnsmasq} [--simple SIMPLE] [--hosts HOSTS]
```
