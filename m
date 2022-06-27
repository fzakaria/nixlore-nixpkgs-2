From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qutebrowser needs the library tldextract in order for qute-pass to work
Date: Mon, 27 Jun 2022 18:37:35 +0000
Message-ID: <179361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179361
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is

Qutebrowser has a userscript called qute-pass, which requires the Python library `tldextract`. However, installing `tldextract` system-wide apparently has no effect on whether qutebrowser can see it. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install qutebrowser
2. Run qute-pass from within qutebrowser `:spawn --userscript qute-pass`
3. Notice that it complains about a missing `tldextract` library. But `tldextract` is already installed and available to the PATH

### Expected behavior
A clear and concise description of what you expected to happen.

I should be able to run qute-pass 

### Notify maintainers
@jagajaga @rnhmjoj @ebzzry @dotlambda



### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.4, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(jon): `"nixos"`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179361
