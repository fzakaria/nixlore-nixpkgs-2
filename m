From: "rtesse" <rtesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rootcint not available
Date: Wed, 08 Mar 2023 14:51:16 +0000
Message-ID: <220160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220160
X-GitHub-Login: rtesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I want like to use root with nix. I successfully installed nix, and I ran the command `nix-shell -p root`. However, rootcint is not available. I used the 22.11 channel as the program is not provided in the unstable channel.

### Steps To Reproduce
Steps to reproduce the behavior:
1.  nix-shell -p root
2. go to the location of the executable
3. rootcint is not present

### Expected behavior
rootcint in installed

### Notify maintainers

@ShamrockLee @veprbl 

### Screenshots
![image](https://user-images.githubusercontent.com/26649180/223743593-a803f60a-a01c-4660-847d-1723ad2b85d2.png)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-darwin"`
 - host os: `Darwin 22.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(rtesse): `"home-manager-22.11.tar.gz, nixpkgs-22.11-darwin-22.11-darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220160
