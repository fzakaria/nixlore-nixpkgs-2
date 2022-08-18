From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NSS patch 'nss-3.15.4-pem-support-20140109.patch.xz' URL is a 404
Date: Thu, 18 Aug 2022 17:00:48 +0000
Message-ID: <187314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187314
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

1. build nss on basically any branch

### Build log
```
  trying http://dev.gentoo.org/~polynomial-c/mozilla/nss-3.15.4-pem-support-20140109.patch.xz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
  100   357  100   357    0     0    816      0 --:--:-- --:--:-- --:--:--   815
    0   261    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
  curl: (22) The requested URL returned error: 404
  error: cannot download nss-3.15.4-pem-support-20140109.patch.xz from any mirror
```

### Additional context

It's from here: https://github.com/NixOS/nixpkgs/blob/0608bffda6cd018075afc7ec73a2c97bd23ae31f/pkgs/development/libraries/nss/generic.nix#L23

http://dev.gentoo.org/~polynomial-c/mozilla/nss-3.15.4-pem-support-20140109.patch.xz seems to be indeed dead.
Couldn't quickly find a mirror using google

### Notify maintainers
@mweinelt 
@ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187314
