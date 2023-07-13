From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: abode no module named jaraco
Date: Thu, 13 Jul 2023 21:31:35 +0000
Message-ID: <243344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243344
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to configure the `abode` integration I get an error in Home Assistant

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `abode` to `services.home-assistant.extraComponents`
2. Try to configure `abode` integration from Home Assistant UI
3. `Error occurred loading flow for integration abode: No module named 'jaraco'`

### Expected behavior
Able to configure `abode`

### Screenshots

### Additional context

### Notify maintainers

@mweinelt @dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"aarch64-linux"`
- host os: `Linux 6.1.21, NixOS, 23.11 (Tapir), 23.11.20230712.2de8efe`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.16.1`
- nixpkgs: `/nix/store/3j9garb3574mxikwbi6zn594j8mjd19s-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243344
