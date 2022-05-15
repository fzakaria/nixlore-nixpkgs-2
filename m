From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openmodelica's compiler doesn't have access to Standard library when run in CLI
Date: Sun, 15 May 2022 11:38:06 +0000
Message-ID: <173139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173139
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running the Openmodelica compiler `omc`, it doesn't have access to the modelica standard library. Probably just some entry similar to this one for `OMEdit` is missing:

https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/science/misc/openmodelica/combined/default.nix#L16-L21

### Steps To Reproduce

No time right now but I wanted to report in parallel to #173138 so that both could be fixed at the same time. I will add a detailed description later if required.

### Expected behavior

The `omc` binary should have access to the Open Modelica library as well (e.g. through the associated environment variable)

### Notify maintainers

@balodja
@smironov

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173139
