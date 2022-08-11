From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shacerc: glslc gets killed on aarch64-darwin (missing/invalid signature)
Date: Thu, 11 Aug 2022 19:19:47 +0000
Message-ID: <186148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186148
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
glslc binary in shaderc has invalid signature

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to compile shader on aarch64-darwin to SPIR-V

### Expected behavior
`glslc` should not be killed

### Additional context
```
$ codesign --verify /nix/store/bh7c8yr9f8d63insp94x9721ppgnjr6b-shaderc-2021.0-bin/bin/glslc                                                                                                                                   main!?
/nix/store/bh7c8yr9f8d63insp94x9721ppgnjr6b-shaderc-2021.0-bin/bin/glslc: invalid signature (code or signature have been modified)
In architecture: arm64
```
### Notify maintainers


### Metadata
`nixpkgs/dd37f38d62587f42b8beb700a2ac98d92ac22de2#legacyPackages.aarch64-darwin.shaderc`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186148
