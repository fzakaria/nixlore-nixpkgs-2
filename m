From: "bmillare" <bmillare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv will not start due to missing libmujs.dylib in the /usr/local/lib folder
Date: Fri, 08 Sep 2023 21:28:14 +0000
Message-ID: <253882.c1712243241@nixpkgs.nixlore.dev>
In-Reply-To: <253882@nixpkgs.nixlore.dev>
References: <253882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253882#issuecomment-1712243241
X-GitHub-Login: bmillare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See same issue on M2 Mac
```
bash-3.2$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
