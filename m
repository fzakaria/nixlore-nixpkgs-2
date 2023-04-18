From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tensorflow-datasets
Date: Tue, 18 Apr 2023 23:40:58 +0000
Message-ID: <226947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226947
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *tensorflow-datasets*

### Build log

https://gist.github.com/dmayle/9888851faa7860e465910a934ddef41a

### Additional context

Python packages `click` and `psutil` were added as requirements for tensorflow-datasets 4.7.0, but missed in the package bump by @mweinelt 

### Notify maintainers
@ndl 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226947
