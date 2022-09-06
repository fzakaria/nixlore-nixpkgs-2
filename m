From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build tor-browser-bundle-bin: 404
Date: Tue, 06 Sep 2022 19:43:00 +0000
Message-ID: <190045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190045
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

`nix-shell -p tor-browser-bundle-bin`

### Build log
```
these 2 derivations will be built:
  /nix/store/s0gv1j6fqzjzgr9kqvndhcgsmwivjzhi-tor-browser-linux64-11.5.1_en-US.tar.xz.drv
  /nix/store/0faf1b6dnqisg7666hhrrn2hs16d9b93-tor-browser-bundle-bin-11.5.1.drv
building '/nix/store/s0gv1j6fqzjzgr9kqvndhcgsmwivjzhi-tor-browser-linux64-11.5.1_en-US.tar.xz.drv'...

trying https://dist.torproject.org/torbrowser/11.5.1/tor-browser-linux64-11.5.1_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   266    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404

trying https://tor.eff.org/dist/torbrowser/11.5.1/tor-browser-linux64-11.5.1_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   146    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404

trying https://tor.calyxinstitute.org/dist/torbrowser/11.5.1/tor-browser-linux64-11.5.1_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download tor-browser-linux64-11.5.1_en-US.tar.xz from any mirror
error: builder for '/nix/store/s0gv1j6fqzjzgr9kqvndhcgsmwivjzhi-tor-browser-linux64-11.5.1_en-US.tar.xz.drv' failed with exit code 1;
       last 10 log lines:
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   146    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       >
       > trying https://tor.calyxinstitute.org/dist/torbrowser/11.5.1/tor-browser-linux64-11.5.1_en-US.tar.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download tor-browser-linux64-11.5.1_en-US.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/s0gv1j6fqzjzgr9kqvndhcgsmwivjzhi-tor-browser-linux64-11.5.1_en-US.tar.xz.drv'.
error: 1 dependencies of derivation '/nix/store/0faf1b6dnqisg7666hhrrn2hs16d9b93-tor-browser-bundle-bin-11.5.1.drv' failed to build

```

### Additional context

Probably just has to be updated: https://tor.calyxinstitute.org/dist/torbrowser/

![image](https://user-images.githubusercontent.com/2829538/188724490-81693e32-ed93-4df1-9591-baea97229a7b.png)


### Notify maintainers

@offline @matejc @thoughtpolice @joachifm @hax404 @KarlJoad

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.2889.67e45078141`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190045
