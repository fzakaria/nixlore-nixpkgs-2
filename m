From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python310Packages.wxPython_4_1 fails to build
Date: Tue, 04 Oct 2022 07:12:37 +0000
Message-ID: <194354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194354
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *python310Packages.wxPython_4_1*

### Build log
```
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
pythonOutputDistPhase
Executing pythonOutputDistPhase
mv: cannot stat 'dist': No such file or directory
```

### Additional context

I think that this is caused by #190487. @FRidh Can you suggest a fix?

I'd prefer fixing the package rather than marking it broken (#193811).

### Notify maintainers

@tfmoraes

### Metadata

nixpkgs 22.05-pre-80690-gfd54651f5ff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194354
