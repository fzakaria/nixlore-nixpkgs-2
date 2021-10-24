From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] home-assistant: pin aioesphomeapi at 9.1.5
Date: Sun, 24 Oct 2021 01:15:47 +0000
Message-ID: <142705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142705
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
2021-10-24 03:09:33 ERROR (MainThread) [homeassistant.config_entries] Error setting up entry esphome-419e28 for esphome
Traceback (most recent call last):
  File "/nix/store/87q1ji9gyqkc5f8m0ki2zv0zcsdslkjq-homeassistant-2021.10.4/lib/python3.9/site-packages/homeassistant/config_entries.py", line 304, in async_setup
    result = await component.async_setup_entry(hass, self)  # type: ignore
  File "/nix/store/87q1ji9gyqkc5f8m0ki2zv0zcsdslkjq-homeassistant-2021.10.4/lib/python3.9/site-packages/homeassistant/components/esphome/__init__.py", line 121, in async_setup_entry
    cli = APIClient(
TypeError: __init__() takes 4 positional arguments but 5 positional arguments (and 3 keyword-only arguments) were given
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142705
base-commit: 0309332f76707dbc699c4a2e63686b88d6e256c3
