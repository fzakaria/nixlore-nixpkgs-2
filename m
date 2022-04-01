From: "hello-smile6" <hello-smile6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Icons do not render in GNOME applications
Date: Fri, 01 Apr 2022 02:55:17 +0000
Message-ID: <166750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166750
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Icons won't render in GNOME applications, even though the icons are installed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `nixpkgs.elementary`.
2. Execute `io.elementary.calendar` and observe the absence of icons.

### Expected behavior
I was expecting for apps to use the installed icon library.

### Screenshots
![image](https://user-images.githubusercontent.com/73048226/161185578-9d00eb4f-0332-4e8d-9962-1476aeee2aae.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
    b4fa72a8bfe0% ls -a .config/plank 
.  ..
b4fa72a8bfe0% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-1021-gcp, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(runner): `"nixpkgs, nixpkgs-stable-21_11-21.11.tar.gz, nixpkgs-unstable"`
 - nixpkgs: `/home/runner/.nix-defexpr/channels/nixpkgs`

b4fa72a8bfe0% b4fa72a8bfe0% ls -a .config/plank 
.  ..
b4fa72a8bfe0% nix-shell -p nix-info --run "nix-info -m"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166750
