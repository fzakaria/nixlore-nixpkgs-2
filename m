From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] applications/plasma-mobile: Add fetch script
Date: Tue, 01 Jun 2021 02:34:21 +0000
Message-ID: <125156.patch.b77fcd30a9c2@nixpkgs.nixlore.dev>
In-Reply-To: <125156@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156/commits/b77fcd30a9c2c51fbd6c18817461e049a3d8cd27
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used similarly to the KDE Gear scripts:

```
 $ ./maintainers/scripts/fetch-kde-qt.sh pkgs/applications/plasma-mobile/
```
---
 pkgs/applications/plasma-mobile/fetch.sh | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/applications/plasma-mobile/fetch.sh

diff --git a/pkgs/applications/plasma-mobile/fetch.sh b/pkgs/applications/plasma-mobile/fetch.sh
new file mode 100644
index 000000000000..29a8e6b4c792
--- /dev/null
+++ b/pkgs/applications/plasma-mobile/fetch.sh
@@ -0,0 +1 @@
+WGET_ARGS=( http://download.kde.org/stable/plasma-mobile/21.05 -A '*.tar.xz' )
