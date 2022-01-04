From: "PartemImperium" <PartemImperium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inkscape does not do anything in aarch64-darwin.
Date: Tue, 04 Jan 2022 07:10:57 +0000
Message-ID: <153444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153444
X-GitHub-Login: PartemImperium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching inkscape from command line the executable is started and it shows up in command + tab but no window shows up and wont quit unless force quit. If I install it as intel darwin (x86_64-darwin) either on an actual intel mac or through rosetta on a m1 it works just fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add inkscape to home-manager or any method of building inkscape
2. Run inkscape in the command line ("inkscape")


### Expected behavior
The app opens and is functional

### Screenshots
![image](https://user-images.githubusercontent.com/88595311/148021913-bc0f8171-7859-4805-b1d1-8d29199b4baa.png)

### Additional context
There is not any errors in the console (that are not also there when running the x86 version that works) but would be happy to share any log files that exist. I just dont know where they are to include here.

### Notify maintainers
@jtojnar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(myUser): `"darwin, home-manager, nixpkgs-22.05pre340506.5c37ad87222"`
 - channels(root): `"darwin, home-manager, nixpkgs-22.05pre335173.56cbe42f166"`
 - nixpkgs: `/Users/myUser/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153444
