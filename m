From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fail2ban fails to launch
Date: Mon, 20 Jun 2022 19:07:22 +0000
Message-ID: <178354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178354
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Fail2ban fails to launch

### Additional context
```console
Jun 20 20:48:42 rust fail2ban-server[122904]: ERROR: cannot import name 'MutableMapping' from 'collections' (/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/lib/python3.10/collections/__init__.py)
```

### Notify maintainers
@edolstra @lovek323 @fpletz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.46, NixOS, 22.11 (Raccoon), 22.11.20220619.5823018`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/store/hcsl8zxvg8jnncid40xnm3drlvdcqd4c-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178354
