From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i2pd: no support for Yggdrasil only router configuration
Date: Tue, 22 Feb 2022 13:06:59 +0000
Message-ID: <161367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161367
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
NixOS has no configuration options for yggdrasil-only i2p router, as described [in documentation](https://i2pd.readthedocs.io/en/latest/tutorials/yggdrasil-only-mode/).

I have configured the server as described [here](https://gist.github.com/ne9z/912773cba81fd638b8541b198f1a8479).

### Steps To Reproduce
Steps to reproduce the behavior:

See [here](https://gist.github.com/ne9z/912773cba81fd638b8541b198f1a8479).

### Expected behavior
User should be able to use i2pd with yggdrasil only.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@edwtjo
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.99, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161367
