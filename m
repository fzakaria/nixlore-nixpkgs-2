From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Tue, 26 Apr 2022 01:50:32 +0000
Message-ID: <170355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

* noto-tools: adjust dependencies to allow running notodiff
* noto-fonts: 
  * 2020-01-23 -> unstable-2022-04-25; various fonts have been added and updated
  * switch to variable fonts (closes #166953)
  * split out Chrome OS core fonts (Arimo, Tinos, Cousine) to new output croscore-fonts
  * add Emoji to test:
![image](https://user-images.githubusercontent.com/322214/165201988-7e3248ac-652a-480f-a524-5f191b3c3214.png)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested NixOS module test `noto-fonts.tests.noto-fonts`
- [x] Tested basic functionality of notodiff
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking - the worst case for the croscore change is falling back to an ugly font so I don't think it's necessary
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170355
base-commit: 293a5455f31039a590cca0b844d134736fedae46
