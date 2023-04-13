From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octavePackages.signal error 404
Date: Thu, 13 Apr 2023 12:54:07 +0000
Message-ID: <226014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226014
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
nix build nixpkgs\#octavePackages.signal
https://hydra.nixos.org/eval/1793459?filter=octave&compare=1793402&full=
### Build log
```
trying https://downloads.sourceforge.net/octave/control-3.5.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0   >
curl: (22) The requested URL returned error: 404
```
### Additional context

The octave forge package repository is being migrated to https://gnu-octave.github.io/packages/

### Notify maintainers

 @KarlJoad @7c6f434c @doronbehar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226014
