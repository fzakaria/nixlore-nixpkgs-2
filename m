From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.15.0 -> 1.16.0
Date: Wed, 17 Feb 2021 12:56:48 +0000
Message-ID: <113397.c780538154@nixpkgs.nixlore.dev>
In-Reply-To: <113397@nixpkgs.nixlore.dev>
References: <113397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113397#issuecomment-780538154
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113397` at 1309f5d5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- networkmanager-fortisslvpn <https://gist.github.com/3faca18352dccbe65d0e3f6558146c71> (gnome3.networkmanager-fortisslvpn)
- openfortivpn <https://gist.github.com/833ff85ec2fb3669410bbb9fb493b033>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/openfortivpn/default.nix:44:5:
```
   |
44 |     license = licenses.gpl3;
   |     ^
```
