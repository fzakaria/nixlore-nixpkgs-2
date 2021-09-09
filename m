From: "anton-dessiatov" <anton-dessiatov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aws-iot-securetunneling-localproxy: init at 2.0.1
Date: Thu, 09 Sep 2021 07:41:19 +0000
Message-ID: <137163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137163
X-GitHub-Login: anton-dessiatov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Using AWS IoT infrastructure for [secure tunneling](https://docs.aws.amazon.com/iot/latest/developerguide/local-proxy.html) requires an application to forward connections from local machine to IoT device in the fleet. This PR packages AWS sample application for doing so.

This application is pretty niche, but it was (and still is) useful for me so maybe someone else could benefit from it as well.

Package name is a bit mouthful but I've borrowed that from GitHub source repository name, so I guess it's okay to keep it to reduce ambiguity.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137163
base-commit: 3a7e5f6c25155e09f7fe4b9ccb13dde339007377
