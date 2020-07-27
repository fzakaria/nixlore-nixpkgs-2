From: "lhrkkk" <lhrkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightworks needs libGL.so.1
Date: Mon, 27 Jul 2020 15:41:40 +0000
Message-ID: <94012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94012
X-GitHub-Login: lhrkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
lightworks needs libGL.so.1


**To Reproduce**
After `nix-env -i lightworks` , when run lightworks-14.0.0, there is en error:
```
/nix/store/rsh3rqhlfi6lv4dlwr2xm4cvykccbp2z-lightworks-14.0.0/lib/lightworks/ntcardvt: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
```

**Additional context**
The pkg file is here `nixpkgs/pkgs/applications/video/lightworks/default.nix `

**Notify maintainers**
@antonxy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94012
