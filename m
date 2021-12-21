From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hash mismatch for grpcio-status-1.43.0.tar.gz
Date: Tue, 21 Dec 2021 22:51:48 +0000
Message-ID: <151647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151647
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# nix-store -r /nix/store/gfl9pp2y3pvgz0yhkhk194sd8d8ws4g2-grpcio-status-1.43.0.tar.gz.drv
this derivation will be built:
  /nix/store/gfl9pp2y3pvgz0yhkhk194sd8d8ws4g2-grpcio-status-1.43.0.tar.gz.drv
building '/nix/store/gfl9pp2y3pvgz0yhkhk194sd8d8ws4g2-grpcio-status-1.43.0.tar.gz.drv'...

trying https://files.pythonhosted.org/packages/source/g/grpcio-status/grpcio-status-1.43.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  8686  100  8686    0     0  88266      0 --:--:-- --:--:-- --:--:-- 88266
error: hash mismatch in fixed-output derivation '/nix/store/gfl9pp2y3pvgz0yhkhk194sd8d8ws4g2-grpcio-status-1.43.0.tar.gz.drv':
         specified: sha256-JVM8TWXX1ROmOPDEuIsrZnAOO/Q+aZWlWjvRXsC3eQI=
            got:    sha256-IXWQBvNqf/v/GH1BkfQRjActiqn6aCOhGq14QqPGzNA=
```

cc @fabaff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151647
