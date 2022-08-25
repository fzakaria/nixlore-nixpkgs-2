From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fixing the meta data of geogebra6 to allow autoupdate
Date: Thu, 25 Aug 2022 07:14:23 +0000
Message-ID: <188260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188260
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Consider not importing geogebra's meta infomation and copying the meta information to geogebra6 instead to allow nixpkgs-update to autoupdate properly.
https://github.com/NixOS/nixpkgs/blob/5f4f29e35e6ad9be1dc4b1c5c1fcba11ea9cfe0a/pkgs/applications/science/math/geogebra/geogebra6.nix#L9


https://github.com/ryantm/nixpkgs-update/issues/314

### Notify maintainers
@sikmir @imsofi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188260
