From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gnome-keyring` leaves `SSH_AUTH_SOCK` unset
Date: Sat, 01 Oct 2022 03:36:39 +0000
Message-ID: <193835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193835
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
I have the `gnome-keyring` service enabled, but whenever I log in, its SSH agent doesn't work. No keys are automatically registered, and I am unable to register any keys manually.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `gnome-keyring`
2. Create a keypair using `ssh-keygen`
3. Restart the system
4. Run `ssh-add -L`

### Expected behavior
A clear and concise description of what you expected to happen.
All of my registered keys should be listed.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
I deleted some old keys earlier today, and the problem started after that, so this may be a problem local to me. However, I cannot find help anywhere else.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.11, NixOS, 22.11 (Raccoon), 22.11.20220928.854fdc6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193835
