From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?thunderbird=E2=80=99s_desktop_file_only_supports_web_browser_MI?= =?utf-8?q?ME_types?=
Date: Fri, 07 Oct 2022 02:04:02 +0000
Message-ID: <194851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194851
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing thunderbird via `environment.systemPackages`, no entries are added to Gnome Default Applications for Mail and Calendar.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install thunderbird
2. Open Gnome Settings
3. Go to Default Applications
4. Confirm that Thunderbird is not in Mail or Calendar lists

### Expected behavior
A clear and concise description of what you expected to happen.
Thunderbird should be in Mail and Calendar in Gnome Default Applications.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@eelco @lovesegfault @pierron @vcunat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.11 (Raccoon), 22.11.20220926.62228cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194851
