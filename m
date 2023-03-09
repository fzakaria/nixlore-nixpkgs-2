From: "Juhayer-Al-Wasif" <Juhayer-Al-Wasif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: microsoft-edge-dev
Date: Thu, 09 Mar 2023 04:51:07 +0000
Message-ID: <220274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220274
X-GitHub-Login: Juhayer-Al-Wasif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 nix-env -iA nixpkgs.microsoft-edge-dev                                                 1 ✘ 
installing 'microsoft-edge-dev-109.0.1495.2'
these 2 derivations will be built:
  /nix/store/awmv0rffvs70sbxs0ldhs80055pgdn9z-microsoft-edge-dev_109.0.1495.2-1_amd64.deb.drv
  /nix/store/7wnm15ick0y886j3brpy4f568qrbav9m-microsoft-edge-dev-109.0.1495.2.drv
building '/nix/store/awmv0rffvs70sbxs0ldhs80055pgdn9z-microsoft-edge-dev_109.0.1495.2-1_amd64.deb.drv'...

trying https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-dev/microsoft-edge-dev_109.0.1495.2-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0    14    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download microsoft-edge-dev_109.0.1495.2-1_amd64.deb from any mirror
error: builder for '/nix/store/awmv0rffvs70sbxs0ldhs80055pgdn9z-microsoft-edge-dev_109.0.1495.2-1_amd64.deb.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-dev/microsoft-edge-dev_109.0.1495.2-1_amd64.deb
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0    14    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download microsoft-edge-dev_109.0.1495.2-1_amd64.deb from any mirror
       For full logs, run 'nix log /nix/store/awmv0rffvs70sbxs0ldhs80055pgdn9z-microsoft-edge-dev_109.0.1495.2-1_amd64.deb.drv'.
error: 1 dependencies of derivation '/nix/store/7wnm15ick0y886j3brpy4f568qrbav9m-microsoft-edge-dev-109.0.1495.2.drv' failed to build
``
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220274
