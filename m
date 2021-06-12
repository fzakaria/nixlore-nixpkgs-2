From: "nothingnesses" <nothingnesses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The `tor-browser-bundle-bin-10.0.17` package fails to install with message: "Assertion failed: size_ < capacity_ (src/libexpr/attr-set.hh: push_back: 54)".
Date: Sat, 12 Jun 2021 13:21:40 +0000
Message-ID: <126669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126669
X-GitHub-Login: nothingnesses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description
The `tor-browser-bundle-bin-10.0.17` package fails to install with message: "Assertion failed: size_ < capacity_ (src/libexpr/attr-set.hh: push_back: 54)".

### Reproduction
Steps to reproduce the behavior:
```
$ nix-env -iA nixpkgs.tor-browser-bundle-bin
```
### Expected behaviour
The package is installed succesfully.

### Actual behaviour
The following messages are outputted:
```
installing 'tor-browser-bundle-bin-10.0.17'
Assertion failed: size_ < capacity_ (src/libexpr/attr-set.hh: push_back: 54)
Aborted
```
### Notify maintainers
@offline @matejc @thoughtpolice @joachifm @hax404 @cap @KarlJoad

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info
copying path '/nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.22_1, void, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.9`
 - channels(a): `"nixpkgs-21.11pre294471.51bb9f3e9ab"`
 - nixpkgs: `/home/a/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126669
