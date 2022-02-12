From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `remarshal` failed to be installed
Date: Sat, 12 Feb 2022 12:06:04 +0000
Message-ID: <159522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159522
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
`remarshal` failed to install

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `nix-shell -p remarshal`
Immediately fails

### Expected behavior
A clear and concise description of what you expected to happen.

It should be installed successfully.

### Screenshots
If applicable, add screenshots to help explain your problem.
Error message:
```
ERROR: Could not find a version that satisfies the requirement tomlkit<0.8,>=0.7 (from remarshal) (from versions: none)
ERROR: No matching distribution found for tomlkit<0.8,>=0.7
error: builder for '/nix/store/1g28d5b91w01irxpqry05a0vrhzays05-remarshal-0.14.0.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./remarshal-0.14.0-py3-none-any.whl
       > Requirement already satisfied: u-msgpack-python<3.0,>=2.6 in /nix/store/nm9kasrf7iq4n2vv7lf6vma7y0yrrc1d-python3.9-u-msgpack-python-2.7.1/lib/python3.9/site-packages (from remarshal==0.14.0) (2.7.1)
       > Requirement already satisfied: cbor2<6.0,>=5.1 in /nix/store/58ca4fc7wzsc2d2xmxywyx7669q4n0m8-python3.9-cbor2-5.4.2/lib/python3.9/site-packages (from remarshal==0.14.0) (5.4.2)
       > Requirement already satisfied: PyYAML in /nix/store/px28dhnb50z2cj2gg630m5dxplwc4wmk-python3.9-PyYAML-6.0/lib/python3.9/site-packages (from remarshal==0.14.0) (6.0)
       > ERROR: Could not find a version that satisfies the requirement tomlkit<0.8,>=0.7 (from remarshal) (from versions: none)
       > ERROR: No matching distribution found for tomlkit<0.8,>=0.7
       For full logs, run 'nix log /nix/store/1g28d5b91w01irxpqry05a0vrhzays05-remarshal-0.14.0.drv'.
```
### Additional context
This error happens if I enable `services.dnscrypt-proxy2.enable`.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixos"`
 - channels(astrojhgu): `"nixos-22.05pre349234.945ec499041"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159522
