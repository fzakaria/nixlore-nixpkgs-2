From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-vault: missing xdg-open
Date: Thu, 29 Apr 2021 13:01:11 +0000
Message-ID: <121154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121154
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Due to missing dependency, browser page never opens during `login`

**To Reproduce**
Steps to reproduce the behavior:
1. `❯ aws-vault login test_profile`

**Expected behavior**
Browser page must open and authentication process finish.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
```bash
❯ aws-vault login test_profile
Opening the SSO authorization page in your default browser (use Ctrl-C to abort)
https://<sso_URL>.amazonaws.com/?user_code=<CODE>
```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.14, NixOS, 21.05pre285574.8e4fe32876c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(ymatsiuk): `""`
 - channels(root): `"nixos-21.05pre285574.8e4fe32876c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: aws-vault
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121154
