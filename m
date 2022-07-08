From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.10-watchdog-2.1.8 failing to build on aarch64-darwin
Date: Fri, 08 Jul 2022 01:52:00 +0000
Message-ID: <175032.c1178448916@nixpkgs.nixlore.dev>
In-Reply-To: <175032@nixpkgs.nixlore.dev>
References: <175032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175032#issuecomment-1178448916
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is fixed by pr #171388:

```shell
$ nix-build $PWD -A python310Packages.watchdog
these 3 paths will be fetched (0.23 MiB download, 1.14 MiB unpacked):
  /nix/store/74cxyqnbjckr0f78g35g14sbgic02ywm-python3.10-watchdog-2.1.8
  /nix/store/q15fraqp7jdlbk9gslfxmski5d6ihcq2-python3.10-pathtools-0.1.2
  /nix/store/r6zvjf89l79rh7xflxzvphyhjghj66kj-python3.10-pyyaml-6.0
copying path '/nix/store/q15fraqp7jdlbk9gslfxmski5d6ihcq2-python3.10-pathtools-0.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/r6zvjf89l79rh7xflxzvphyhjghj66kj-python3.10-pyyaml-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/74cxyqnbjckr0f78g35g14sbgic02ywm-python3.10-watchdog-2.1.8' from 'https://cache.nixos.org'...
/nix/store/74cxyqnbjckr0f78g35g14sbgic02ywm-python3.10-watchdog-2.1.8
```
