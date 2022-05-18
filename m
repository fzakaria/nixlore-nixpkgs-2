From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sourcehut.coresrht: imcompatible with python3Packages.jinja2 3.1+
Date: Wed, 18 May 2022 17:05:24 +0000
Message-ID: <173515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173515
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug


### Steps To Reproduce
Enable any SourceHut service, it will crash pointing to some failed import from jinja2.

### Expected behavior
Services up and running.

### Additional context
Upstream has fixed this: https://git.sr.ht/~sircmpwn/core.sr.ht/commit/46791bf5ebc722d348ff47b0d106932c6f5f9e1c

Therefore upgrading SourceHut packages should fix the crash.  I am trying to but newer versions seems to have different build input requirements, didn't get them to build so far.  Someone more experienced with nix might be able to do this better.

### Notify maintainers
@ju1m

### Metadata
- system: `"x86_64-linux"`
- host os: `Linux 5.10.98.23-livepatched, NixOS, 22.05 (Quokka), 22.05pre377574.fb222e00868`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.8.0`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173515
