From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdvlk 32bit
Date: Sun, 12 Jul 2020 22:38:35 +0000
Message-ID: <93027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93027
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
#82305 introduced amdvlk to nixos already, but afaict this only works with 64bit application, but since a lot of especially games are still 32bit it really would be nice to also be able to run those with amdvlk.

I currently have this:
```nix
{
environment.variables.VK_ICD_FILENAMES = "${pkgs.amdvlk}/share/vulkan/icd.d/amd_icd64.json:/run/opengl-driver-32/share/vulkan/icd.d/radeon_icd.i686.json";
}
```

In my nixos configuration to make sure that if possible amdvlk is used but also to make sure 32bit applications can still run

**Metadata**

should be the same

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93027
