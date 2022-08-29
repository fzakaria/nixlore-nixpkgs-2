From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Fails to register service workers breaking web views
Date: Mon, 29 Aug 2022 19:10:30 +0000
Message-ID: <188222.c1230739267@nixpkgs.nixlore.dev>
In-Reply-To: <188222@nixpkgs.nixlore.dev>
References: <188222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188222#issuecomment-1230739267
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked two coworkers that were still on Big Sur to try running VS Code with Nix and I got some interesting results:

## Coworker A

Reproduced the issue:

https://user-images.githubusercontent.com/7005773/187278379-1cd45f4d-108c-48ff-80b2-4391f14481c8.png

  nix-info output
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs"`
 - channels(ckisielius): `"darwin"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
## Coworker B:

Could not reproduce the issue:

https://user-images.githubusercontent.com/7005773/187279035-e5d84fe5-d417-47d7-b327-bf474f1d9399.png

  nix-info output
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
