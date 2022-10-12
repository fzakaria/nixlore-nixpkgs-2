From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser-qt6: :help doesn't load
Date: Wed, 12 Oct 2022 06:16:35 +0000
Message-ID: <195626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195626
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This error occurs when trying to open the help page.
```
23:13:04 ERROR: SchemeOSError while handling qute://* URL: [Errno 2] No such file or directory: '/nix/store/l8n17zmc8nxbxkgnhvdgk2qjm9vf6zx2-qutebrowser-unstable-2022-09-16/lib/python3.10/site-packages/qutebrowser/html/doc/index.html'
```

!["qute" links are blocked error screenshot](https://user-images.githubusercontent.com/782440/195264469-5aa0466b-5f98-4e8d-b227-7dff1eaba6be.png)

### Steps To Reproduce
Steps to reproduce the behavior:
Launch qutebrowser-qt6
Run :help

### Expected behavior
Loads help page

### Notify maintainers
@nrdxp (since added qt6 build, although not a maintainer)
@jagajaga @rnhmjoj @ebzzry @dotlambda

Note this doesn't happen for the qt5 build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195626
