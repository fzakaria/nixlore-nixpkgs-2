From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.9-jupyterlab_server-2.12.0 tests failing
Date: Mon, 06 Jun 2022 15:25:29 +0000
Message-ID: <176525.c1147576948@nixpkgs.nixlore.dev>
In-Reply-To: <176525@nixpkgs.nixlore.dev>
References: <176525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176525#issuecomment-1147576948
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I tried putting sandbox = true in /etc/nix/nix.conf but it didn't seem to do anything.

```
dom@Wandle etc % cat /etc/nix/nix.conf 
cat /etc/nix/nix.conf 
sandbox = true
build-users-group = nixbld
dom@Wandle etc % nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.5.0, macOS 12.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
