From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: File roller can't unzip rar files correctly
Date: Tue, 29 Mar 2022 12:49:33 +0000
Message-ID: <166241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166241
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
File roller can't unzip rar files correctly. The extracted files are very large (more that 900M with a 12K file). I also reported upstream but the developer can't reproduce this problem. See https://gitlab.gnome.org/GNOME/file-roller/-/issues/153

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open an rar file created by winrar.
2. ...
3. ...

### Expected behavior
The file should be extracked correctly. Since bsdtar works well there are some problems in file roller..

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
A test file.
[This is a test file.zip](https://github.com/NixOS/nixpkgs/files/8371508/This.is.a.test.file.zip)

### Notify maintainers

@NixOS/gnome

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.26-hardened1, NixOS, 22.05 (Quokka), 22.05pre364329.ce8cbe3c01f`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166241
