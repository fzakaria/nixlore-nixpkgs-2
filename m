From: "LazyGeniusMan" <LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Request] kdeGear: Add Package Subset
Date: Mon, 12 Sep 2022 12:21:49 +0000
Message-ID: <190926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190926
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As far I understand, all KDE Applications is under `libForQt5.kdeGear` or `plasma5Packages.kdeGear` package set. IMHO it would be nice if those app have some kind of "Subset" for each category. KDE Applications listed categories for their apps [^1]. Some other distro also put them into each category [^2] [^3]. If it's implemented, it would be possible to install or exclude KDE Application based on their category. 

I wonder which one is easier? create/rearrange package set or create an option/module (that contain `environment.systemPackages`) for that?

[^1]: https://apps.kde.org/categories/
[^2]: https://archlinux.org/packages/extra/any/kde-applications-meta/
[^3]: https://packages.debian.org/source/sid/meta-kde

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190926
