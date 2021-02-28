From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor-browser: 404 error when downloading the source
Date: Sun, 28 Feb 2021 11:23:59 +0000
Message-ID: <114643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114643
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It is not possible to install Tor-browser, we get an error 404 at install time.

**To Reproduce**
Steps to reproduce the behavior:
1. Install the lastest tor-browser. For example if you have flake `nix shell github:NixOs/nixpkgs/bdfd501#tor-browser-bundle-bin`
2. Observe an error
```
$ nix shell github:NixOs/nixpkgs/bdfd501#tor-browser-bundle-bin
error: --- Error --- nix-daemon
builder for '/nix/store/4wl7mfrw2drbpxgxiks3gyx9z2jq78gb-tor-browser-linux64-10.0.9_en-US.tar.xz.drv' failed with exit code 1; last 7 log lines:
  
  trying https://dist.torproject.org/torbrowser/10.0.9/tor-browser-linux64-10.0.9_en-US.tar.xz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download tor-browser-linux64-10.0.9_en-US.tar.xz from any mirror
error: --- Error --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
path '/nix/store/8i1bkx462vgl6wdrfaf9j9594q58sq16-tor-browser-linux64-10.0.9_en-US.tar.xz' is not valid
```
**Notify maintainers**

@offline @matejc @thoughtpolice @joachifm @hax404 @cap @KarlJoad

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114643
