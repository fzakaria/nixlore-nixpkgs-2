From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdal: dependency cycle between /lib and /bin prevents multiple outputs
Date: Wed, 16 Aug 2023 23:20:38 +0000
Message-ID: <249647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249647
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: #249220. Comment: https://github.com/NixOS/nixpkgs/pull/249220#issuecomment-1678996841

If it's possible to remove this, we'd cut the size of the `gdal` (and `gdalMinimal`) lib closure down even further.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249647
