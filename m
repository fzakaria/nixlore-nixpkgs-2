From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Tue, 12 Oct 2021 19:16:33 +0000
Message-ID: <139887.c941328539@nixpkgs.nixlore.dev>
In-Reply-To: <139887@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#issuecomment-941328539
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/vvrn1bd8lr16m1ixllbvlxyxbsmkbgbn-release-0.3.0.tar.gz
source root is yaml-cpp-release-0.3.0
setting SOURCE_DATE_EPOCH to timestamp 1327135916 of file yaml-cpp-release-0.3.0/yaml-cpp.pc.cmake
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/k30pc3chcgqd3zpmf4khif3w1jb4narm-4f48727b365962e31451cd91027bd797bc7d2ee7.patch
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/yaml-cpp-config.cmake.in
|+++ b/yaml-cpp-config.cmake.in
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
```
