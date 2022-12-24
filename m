From: "cattingcat" <cattingcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ArgoCD utility doesn't provide web ui for core setup
Date: Sat, 24 Dec 2022 22:19:57 +0000
Message-ID: <207618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207618
X-GitHub-Login: cattingcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
```
# argocd admin dashboard
Argo CD UI is available at http://localhost:8080
```
But
https://user-images.githubusercontent.com/5341725/209452139-113fabce-de6c-4bb2-8a42-d344dac355e6.png

I think the problem is copying assets for web-app to bin folder (but I'm not sure how it works)

### Steps To Reproduce
Steps to reproduce the behavior:
1. argocd admin dashboard
2. Open link
3. Issue appears

### Expected behavior
Web UI

### Screenshots
https://user-images.githubusercontent.com/5341725/209452139-113fabce-de6c-4bb2-8a42-d344dac355e6.png

### Additional context
Core installation of cluster without UI, but with UI locally

### Notify maintainers
@shahrukh330 @bryanasdev000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207618
