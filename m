From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: singularity may be out-dated
Date: Mon, 06 Jul 2020 15:09:04 +0000
Message-ID: <92466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92466
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
The current version singularity 3.2.1 may be out-dated, so that it work abnormally. Should be upgraded to 3.5.3

**To Reproduce**
Steps to reproduce the behavior:
```
singularity shell <any sif file>
```
**Expected behavior**
A clear and concise description of what you expected to happen.
Start a shell normally

**Screenshots**
If applicable, add screenshots to help explain your problem.
```
container creation failed: mount /proc/self/fd/3->/var/singularity/mnt/session/rootfs error: can't mount image /proc/self/fd/3: failed to mount squashfs filesystem: invalid argument
```
**Additional context**
According to [this issue of singularity](https://github.com/hpcng/singularity/issues/5414#issue-651548186)
This is because that the singularity 3.2.1 is out-dated,
"This issue is due to a mount option passed, which is not ignored on newer kernels and leads to an error. Please use Singularity 3.5.3 to address this issue."

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.50, NixOS, 20.03.2447.afa9ca61924 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2447.afa9ca61924"`
 - channels(astrojhgu): `"nixos-19.09beta317.88f32cca5a4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92466
