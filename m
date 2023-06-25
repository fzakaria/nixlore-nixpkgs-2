From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixos-23.05 -> spotdl
Date: Sun, 25 Jun 2023 12:55:20 +0000
Message-ID: <239733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239733
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

https://hydra.nixos.org/job/nixos/release-23.05/nixpkgs.spotdl.x86_64-linux

Failure happens locally as well when trying to build spotdl on the nixos-23.05 branch.

### Logs:

this the tail of the log:
```
=========================== short test summary info ============================
FAILED tests/providers/audio/test_youtube.py::test_yt_search - spotdl.providers.audio.base.AudioProviderError: YT-DLP download error - htt...
=========== 1 failed, 49 passed, 14 deselected, 5 warnings in 8.88s ============
/nix/store/5wdlffjhcr4i43sfajxcvx3lvnkryh5y-stdenv-linux/setup: line 1604: pop_var_context: head of shell_variables not a function context
```
The last line is apparently unrelated:
https://github.com/NixOS/nixpkgs/issues/214822

### Notify maintainers

@dotlambda (maintainer) @fabaff (recent bumps)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239733
