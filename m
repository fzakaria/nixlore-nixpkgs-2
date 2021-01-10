From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser-bundle-bin: download error
Date: Sun, 10 Jan 2021 14:43:20 +0000
Message-ID: <108954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108954
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The download for `tor-browser-bundle-bin` fails with a 404 error.

**To Reproduce**
Steps to reproduce the behavior:
```
nix-shell -p pkgs.tor-browser-bundle-bin
```

**Expected behavior**
Tor installs

**Additional context**
```
these 2 derivations will be built:
  /nix/store/pwq01c17ayvzv6hjdxgl838dcgc1bs4f-tor-browser-linux64-10.0.5_en-US.tar.xz.drv
  /nix/store/4bm785cxyvap0ykl8y23c5ibq9433x0q-tor-browser-bundle-bin-10.0.5.drv
Resolved derivation: '/nix/store/pwq01c17ayvzv6hjdxgl838dcgc1bs4f-tor-browser-linux64-10.0.5_en-US.tar.xz.drv' -> '/nix/store/fa4w72m6pwhp1fzfcg83jpcd1m013n0d-tor-browser-linux64-10.0.5_en-US.tar.xz.drv'...
building '/nix/store/fa4w72m6pwhp1fzfcg83jpcd1m013n0d-tor-browser-linux64-10.0.5_en-US.tar.xz.drv'...

trying https://dist.torproject.org/torbrowser/10.0.5/tor-browser-linux64-10.0.5_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download tor-browser-linux64-10.0.5_en-US.tar.xz from any mirror
error: --- Error --- nix-daemon
builder for '/nix/store/fa4w72m6pwhp1fzfcg83jpcd1m013n0d-tor-browser-linux64-10.0.5_en-US.tar.xz.drv' failed with exit code 1; last 7 log lines:

  trying https://dist.torproject.org/torbrowser/10.0.5/tor-browser-linux64-10.0.5_en-US.tar.xz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download tor-browser-linux64-10.0.5_en-US.tar.xz from any mirror
error: --- Error --------------------------------------- nix-shell
path '/nix/store/0yy6si2r8sd4y1dvjggmnhf29779arsw-tor-browser-linux64-10.0.5_en-US.tar.xz' is not valid
```

**Notify maintainers**
@offlinehacker @matejc @doublec @thoughtpolice @joachifm @hax404 @scaredmushroom @KarlJoad

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.87, NixOS, 21.03.20210107.f211631 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-21.03pre257339.83cbad92d73"`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: tor-browser-bundle-bin
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108954
