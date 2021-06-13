From: "alsoijw" <alsoijw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AMD random video crash
Date: Sun, 13 Jun 2021 18:02:16 +0000
Message-ID: <126771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126771
X-GitHub-Login: alsoijw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After a random time, the screen stops updating, and then it is filled with garbage.

**Additional context**
```
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00701031
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x800106a06000 from client 27
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:7 pasid:32772, for process sway pid 2192 thread sway:cs0 pid 2194)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00701031
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x800106a0c000 from client 27
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:7 pasid:32772, for process sway pid 2192 thread sway:cs0 pid 2194)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00701031
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x800106a09000 from client 27
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:7 pasid:32772, for process sway pid 2192 thread sway:cs0 pid 2194)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00701031
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x800106a08000 from client 27
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:7 pasid:32772, for process sway pid 2192 thread sway:cs0 pid 2194)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00701031
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x800106a03000 from client 27
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:7 pasid:32772, for process sway pid 2192 thread sway:cs0 pid 2194)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00701031
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x800106a02000 from client 27
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:7 pasid:32772, for process sway pid 2192 thread sway:cs0 pid 2194)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00701031
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x800107180000 from client 27
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:7 pasid:32772, for process sway pid 2192 thread sway:cs0 pid 2194)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00701031
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x800106a04000 from client 27
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:7 pasid:32772, for process sway pid 2192 thread sway:cs0 pid 2194)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00701031
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x800106a01000 from client 27
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:7 pasid:32772, for process sway pid 2192 thread sway:cs0 pid 2194)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00701031
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x800106a00000 from client 27
июн 13 20:23:12 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:7 pasid:32772, for process sway pid 2192 thread sway:cs0 pid 2194)
```

**Notify maintainers**
@thoughtpolice
@primeos 
@vcunat

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.10, NixOS, 21.05.956.81b3481d79a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.956.81b3481d79a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
attribute:
- mesa
- linuxPackages_5_12.kernel
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126771
