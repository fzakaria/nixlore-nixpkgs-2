From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchYarnDeps doesn't support proxy
Date: Tue, 01 Nov 2022 09:07:13 +0000
Message-ID: <198910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198910
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
fetchYarnDeps uses js code to download and looks like proxy support is not considered.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set httpProxy
2. Download something behind the proxy
3. See error

### Expected behavior
It support proxy as other fetchers.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@yu-re-ka
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198910
