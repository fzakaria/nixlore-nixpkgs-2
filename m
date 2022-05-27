From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: symbola fails to unpack
Date: Fri, 27 May 2022 03:43:00 +0000
Message-ID: <174849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174849
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the remote file or [fetchzip changed](https://github.com/NixOS/nixpkgs/pull/173430), but something seems to have broken recently...

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *symbola*

### Build log
```
builder for '/nix/store/10cny769wbnnavab5hh11qllgq0bvk3y-symbola-13.00.drv' failed with exit code 1; last 8 log lines:
  
  trying https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/Symbola.zip
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
  100 3581k  100 3581k    0     0   691k      0  0:00:05  0:00:05 --:--:--  812k
  unpacking source archive /build/Symbola.zip
  error: zip file must contain a single file or directory.
  hint: Pass stripRoot=false; to fetchzip to assume flat list of files.
```

### Additional context

This also seems to be out of date since there's a version 14, but it's [uploaded as a pdf attachment rather than a zip???](https://dn-works.com/wp-content/uploads/2021/UFAS121921/Symbola.pdf)

### Notify maintainers
cc @marsam 

### Metadata

22aa8e5c7a19a9e74af9f223b0e033341629d92d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174849
