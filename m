From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: 0.17.1.5 -> 0.17.1.6
Date: Fri, 11 Dec 2020 22:55:59 +0000
Message-ID: <106596.c743469029@nixpkgs.nixlore.dev>
In-Reply-To: <106596@nixpkgs.nixlore.dev>
References: <106596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106596#issuecomment-743469029
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2020-12-10T20:30:05 monero 0.17.1.5 -> 0.17.1.6 https://github.com/monero-project/monero/releases
2020-12-10T20:30:15 FAIL Received ExitFailure 1 when running
Raw command: /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/bin/nix eval -f . pkgs.monero.src.urls
Standard error:

error: attribute 'urls' in selection path 'pkgs.monero.src.urls' not found
Received ExitFailure 1 when running
Raw command: /nix/store/7rvp30nz4wissy497kyzjks04vgnlcrv-nix-2.3.7/bin/nix eval -f . pkgs.monero.urls
Standard error:

error: attribute 'urls' in selection path 'pkgs.monero.urls' not found
```
from https://r.ryantm.com/log/2020-12-10.log
