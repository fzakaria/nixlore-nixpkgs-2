From: "ulvgard" <ulvgard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: font ttf-envy-code-r fail installation
Date: Wed, 08 Jun 2022 11:34:48 +0000
Message-ID: <176877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176877
X-GitHub-Login: ulvgard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can not install the font ttf-envy-code-r

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixos.ttf-envy-code-r`
2. Relevant part of build log, including the error is: 
```Console
...
building '/nix/store/m3ydf0is6kpn978966flzzbbhd5al89f-ttf-envy-code-r-0.PR7.drv'...

trying http://download.damieng.com/fonts/original/EnvyCodeR-PR7.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   183  100   183    0     0   2149      0 --:--:-- --:--:-- --:--:--  2178
100  168k  100  168k    0     0   263k      0 --:--:-- --:--:-- --:--:--  263k
unpacking source archive /build/EnvyCodeR-PR7.zip
unzip:  cannot find or open /build/file, /build/file.zip or /build/file.ZIP.
error: builder for '/nix/store/m3ydf0is6kpn978966flzzbbhd5al89f-ttf-envy-code-r-0.PR7.drv' failed with exit code 9;
       last 8 log lines:
       >
       > trying http://download.damieng.com/fonts/original/EnvyCodeR-PR7.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   183  100   183    0     0   2149      0 --:--:-- --:--:-- --:--:--  2178
       > 100  168k  100  168k    0     0   263k      0 --:--:-- --:--:-- --:--:--  263k
       > unpacking source archive /build/EnvyCodeR-PR7.zip
       > unzip:  cannot find or open /build/file, /build/file.zip or /build/file.ZIP.
...
```


### Expected behavior
Package builds and install without error

### Additional context
Possibly related to this: https://github.com/NixOS/nixpkgs/pull/173430 

### Notify maintainers
No maintainer in meta. @OmnipotentEntity was last person to work on this package (master).

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.538.d9794b04bff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176877
