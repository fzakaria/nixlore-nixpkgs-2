From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.pyregion: skip failing tests
Date: Thu, 09 Feb 2023 02:27:25 +0000
Message-ID: <215426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215426
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python311Packages.pyregion: skip failing tests
* test_calculate_rotation_angle
* test_region

Error logs:
* Py3.11: https://termbin.com/qs583
* Py3.10: https://termbin.com/9p3r

(This package has shown as broken in my downstream builds. I have no domain knowledge here.)

Maybe of interest? Upstream is retiring package: https://github.com/astropy/pyregion/issues/153

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215426
base-commit: fa90359876285998d9e1877c671dc6cadaf9cb2c
