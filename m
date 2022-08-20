From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NV_CONTROL (nvidia-settings) is non-functional
Date: Sat, 20 Aug 2022 05:32:13 +0000
Message-ID: <187543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187543
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On a NixOS unstable from earlier today running `nvidia-settings -q all` returns nothing. Also launching the GUI doesn't allow for any settings. If I try to run `gwe` from the cli, it informs me that the "nv-control x extension is not found".

IIRC, these tools used to work several years ago, but something has broken since then.

### Steps To Reproduce
Steps to reproduce the behavior:
`nvidia-settings -q all`

### Expected behavior
I need `nvidia-settings` to control my GPU fans, so I would like it to function as expected

### Screenshots
![2022-08-19_23-08-1660973451](https://user-images.githubusercontent.com/34083928/185730477-52b133d4-0a71-4724-90bf-0a354c3a0adf.jpg)

### Additional context
 Not sure if it is something specific to my setup (PRIME laptop with render offload) or if it is broken for everyone?

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.54-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220819.1882611`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/store/jqqk07gssjg81hzas06966cdczg83c8v-z72lgm9v5mlq5819wa9a5qbbijz5x4rv-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187543
