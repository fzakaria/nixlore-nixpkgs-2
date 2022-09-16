From: "boozedog" <boozedog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgadmin 6.12 failed to build
Date: Fri, 16 Sep 2022 15:31:06 +0000
Message-ID: <191511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191511
X-GitHub-Login: boozedog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build pgadmin.service

### Build log
```
building the system configuration...
error: builder for '/nix/store/qvd2f9k1nakpdrbnc7627a32h3himixy-python3.10-flask-2.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'Flask-2.2.2.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/Flask-2.2.2/dist /build/Flask-2.2.2
       > Processing ./Flask-2.2.2-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement Werkzeug>=2.2.2 (from flask) (from versions: none)
       > ERROR: No matching distribution found for Werkzeug>=2.2.2
       > 
       For full logs, run 'nix log /nix/store/qvd2f9k1nakpdrbnc7627a32h3himixy-python3.10-flask-2.2.2.drv'.
error: 1 dependencies of derivation '/nix/store/shjp3g6fcag9a693260j2dk21kjvnysi-pgadmin-6.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v2afk6yvxgbny0k88g3dwjqza17aq0ad-unit-pgadmin.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vglfmmw4qnrxx5k097pjgjzmpa9p9d3m-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ss52bi9ja5rvw2s9k9yh7mvpzac67mgb-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gsszxmchwjagg9wjlv9h7apq2cp6lsyc-nixos-system-dab-xps-nixos-22.11.20220914.1158501.drv' failed to build
```

### Additional context
Add any other context about the problem here.

### Notify maintainers
@gador 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
Built from flake using nixos-unstable
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191511
