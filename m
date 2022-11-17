From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kdenlive: cannot set pitch compensation because "MLT must be compiled with the rubberband library"
Date: Thu, 17 Nov 2022 17:15:12 +0000
Message-ID: <201654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201654
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
cannot use pitch compensation in kdenlive despite having mlt and rubberband installed/introduced via nix-shell

### Steps To Reproduce
Steps to reproduce the behavior:
1. open kdenlive
2. add video with audio or just audio
3. right click on audio, select "Change Speed"
4. see that Pitch Compensation is disabled because "MLT must be compiled with the rubberband library"

### Expected behavior

There should be some way to enable this.

### Screenshots
![image](https://user-images.githubusercontent.com/43851243/202512491-1c7860ba-a9d4-4f99-b627-6dfa0413ca4e.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

kdenlive: @turion 
rubberband: @cillianderoiste @MarcWeber 
mlt: @tohl @peti 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.8, NixOS, 22.11 (Raccoon), 22.11.20221114.dad4de1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(beef): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201654
