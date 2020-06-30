From: "lhrkkk" <lhrkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The Typora pkg cannot work. The downlaod URL cannot be reached.
Date: Tue, 30 Jun 2020 13:09:39 +0000
Message-ID: <91838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91838
X-GitHub-Login: lhrkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the Bug**
The Typora pkg cannot work:

https://github.com/NixOS/nixpkgs/blob/594b74c47629b9ca6cd9e16e7e90fc77a1a853d0/pkgs/applications/editors/typora/default.nix


**To Reproduce**
During the package installation, This message will occur: 

```
trying https://www.typora.io/linux/typora_0.9.73_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 
error: cannot download typora_0.9.73_amd64.deb from any mirror
```

The URL `https://www.typora.io/linux/typora_0.9.73_amd64.deb` cannot be reached.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91838
