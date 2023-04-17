From: "wbehrens-on-gh" <wbehrens-on-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty: EGL: failed to get EGL display: Success
Date: Mon, 17 Apr 2023 01:53:49 +0000
Message-ID: <226566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226566
X-GitHub-Login: wbehrens-on-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running attempting to run kitty in sway the following error is returned
![image](https://user-images.githubusercontent.com/35979547/232359368-48b298ed-9e9e-48d3-b27f-d16ed4ad1770.png)
I'm assuming this is an error in the kitty or sway it packaged

### Additional context
Currently running in QEMU using the QXL video driver

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[will@qemu:~]$ nix-shell -p nix-info --run "nix-info -m"
```
![image](https://user-images.githubusercontent.com/35979547/232359575-29d15eed-859f-4207-850d-7f7997108ccc.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226566
