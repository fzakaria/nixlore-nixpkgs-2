From: "jnoortheen" <jnoortheen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: not able to open desktop application entries
Date: Sat, 08 Aug 2020 18:38:59 +0000
Message-ID: <94954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94954
X-GitHub-Login: jnoortheen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have installed `nix` on `Manjaro OS` with KDE desktop. I have installed `megasync` from nixpkgs and added following to `~/.profile`
```
if [ -e ~/.nix-profile/etc/profile.d/nix.sh ]
then 
	source ~/.nix-profile/etc/profile.d/nix.sh
fi # added by Nix installer
export XDG_DATA_DIRS=$HOME/.nix-profile/share:"${XDG_DATA_DIRS:-/usr/local/share/:/usr/share/}"
```
now the application entry appears in launcher. When I try to open it,
![image](https://user-images.githubusercontent.com/6702219/89717399-fd58bf00-d9d3-11ea-8ada-aabdf083542f.png)
![image](https://user-images.githubusercontent.com/6702219/89717403-05b0fa00-d9d4-11ea-8d15-da09bd7ecc9e.png)

**To Reproduce**
Steps to reproduce the behavior:
1. install nix on any other OS and install a gui application
2. update ~/.profile entry
3. try to launch that gui app from that desktop's launcher

**Expected behavior**
The application should be launched

**Additional context**
nix version: 2.3.7

**Notify maintainers**

**Metadata**
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.7.9-1-MANJARO, Manjaro Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(noor): `"nixpkgs-20.09pre234914.e6d81a9b89e"`
 - nixpkgs: `/home/noor/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94954
