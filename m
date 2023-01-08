From: "mpasternacki" <mpasternacki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Sun, 08 Jan 2023 18:36:22 +0000
Message-ID: <132646.c1374899453@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-1374899453
X-GitHub-Login: mpasternacki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The report doesn't mention what `hostname --fqdn` actually prints for the author, so I'm not sure if it's the same issue, but on my system, `nixpkgs-unstable` with `networking.hostName` and `networking.domain` set, `hostname --fqdn` shows only short hostname (without domain).

```
[japhy@bmo:~] % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.17, NixOS, 23.05 (Stoat), 23.05.20230106.b3818a4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```
