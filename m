From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BOINC: wcgrid_opng_autodockgpu_7.28_x86_64 error while loading shared libraries: libz.so.1
Date: Mon, 03 Oct 2022 19:30:54 +0000
Message-ID: <194275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194275
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
WCG has now GPU WUs.

They fails, because libz is missing. Please add it.

Also backport to NixOS stable.
```
<core_client_version>7.18.1</core_client_version>
<![CDATA[
<message>
process exited with code 127 (0x7f, -129)</message>
<stderr_txt>
../../projects/www.worldcommunitygrid.org/wcgrid_opng_autodockgpu_7.28_x86_64-pc-linux-gnu__opencl_ati_102: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory

</stderr_txt>
]]>
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run wcgrid_opng_autodockgpu_7.28_x86_64 WU in BOINC

### Expected behavior
It should work out of the box.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@Luflosi

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.05 (Quokka), 22.05.3389.9cac4585028`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194275
