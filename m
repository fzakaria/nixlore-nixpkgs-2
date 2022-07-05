From: "boozedog" <boozedog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.ua-parser hash mismatch
Date: Tue, 05 Jul 2022 12:11:07 +0000
Message-ID: <180226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180226
X-GitHub-Login: boozedog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't get pgadmin4 to install using following:
```
services = {
   pgadmin = {
      enable = true;
      initialEmail = "pgadmin@dude";
      initialPasswordFile = "/home/dude/pgadmin.pwd";
    };
    postgresql.package = pkgs.postgresql_14;
}
```
I get following output
```
error: hash mismatch in fixed-output derivation '/nix/store/wj1r2izkm5ycvaz642v4nyag90cbzg0f-source.drv':
         specified: sha256-CwwVaToy5se5dZ4m1EHn8qgvprK82/Sgpos4lHedIUc=
            got:    sha256-TtOj1ZL8+4T95AgF9ErvI+0W35WQ23snFhCyCbuRjxM=
error: 1 dependencies of derivation '/nix/store/0sldhdlhx2nvwbxnk23w7ydpdvjq67s8-python3.10-ua-parser-0.15.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kq6xq63gmmnvrl0l1byxwx4vnahbwfbw-python3.10-user-agents-2.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0xmdpzbgq89caag21zsf5qj0gwxxj9x4-pgadmin-6.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r4hh6b8cdh2cp79wzbyqvsacbf2yfb7h-unit-pgadmin.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5n6pm91mg8kga1lc911953bj3g8ngcrv-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/362c8kp0izcmb12dsb86xv4mkgbx332j-etc.drv' failed to build
```
### Steps To Reproduce
Steps to reproduce the behavior:

I'm running this in a flake

### Expected behavior
A clear and concise description of what you expected to happen.

pgadmin4 v6.10 installed

### Screenshots
If applicable, add screenshots to help explain your problem.

N/A

### Additional context
Add any other context about the problem here.

N/A

### Notify maintainers

@gador

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

I'm running this in a flake

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180226
