From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Moving to Go 1.21 by default in nixpkgs
Date: Mon, 18 Sep 2023 14:45:24 +0000
Message-ID: <255907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255907
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current default version for Go in nixpkgs is 1.20, we should attempt for the next release to switch to Go 1.21 as a default version rather than keeping 1.20 as it is already quite old, see https://endoflife.date/go.

More and more packages are adopting `buildGo121Package` as it appears that 1.21 is being required by downstream packages.

This is a tracking issue for this problem.


**Maintainers**

cc @kalbasit @Mic92 @zowoq @qbit

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255907
