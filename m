From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam client Asian fonts issue
Date: Sat, 18 Jun 2022 08:59:14 +0000
Message-ID: <178121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178121
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asian characters are all rendered as squares in client(not in games). Looks like steam client is not picking up system font configs?

### Steps To Reproduce
```
 ;; with latest unstable branch
  programs.steam.enable = true;
```
### Screenshots
![image](https://user-images.githubusercontent.com/9002575/174430468-80c5d5ac-cef0-4dcb-993e-9cd61efc57cd.png)
![image](https://user-images.githubusercontent.com/9002575/174430506-2d7a1846-4d05-4ace-b809-db8618d323d7.png)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.14, NixOS, 22.11 (Raccoon), 22.11.20220614.6616de3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178121
