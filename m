From: "camtauxe" <camtauxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdfstudio: Can't build due to a 404 when fetching the source
Date: Tue, 28 Jun 2022 21:20:04 +0000
Message-ID: <179490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179490
X-GitHub-Login: camtauxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

(shown here with `nix` command syntax)
1. `NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#pdfstudio`

### Build log
```
trying https://download.qoppa.com/pdfstudio/v2021/PDFStudio_v2021_1_3_linux64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0   330    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download PDFStudio_v2021_1_3_linux64.deb from any mirror
```

### Additional context

Trying that same URL in a browser does indeed get a 404. I guess Qoppa changed how their files or named (or worse, removed them).

### Notify maintainers

- @PhilippWoelfel 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.05 (Quokka), 22.05.20220623.b824c03`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179490
