From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xdg-open does not work in steam-run
Date: Tue, 13 Jun 2023 15:59:07 +0000
Message-ID: <237581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237581
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Xdg-open does not work in steam-run, meaning that if an app tries to open a link, it will just fail. It is quite an issue, for instance some programs need to send a link to work…

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ steam-run bash
$ xdg-open https://test.com
```

this is true even with
```
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
  };

```

### Expected behavior
I expect this to open in, e.g., firefox.

## System

I’m running on 2caf4ef5005ecc68141ecb4aac271079f7371c44

### Notify maintainers

@LunNova  : I have no idea who I should notify, but I saw that you worked on this related PR that is certainly related https://github.com/NixOS/nixpkgs/issues/160923

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237581
