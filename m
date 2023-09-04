From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bililiverecorder: add mainProgram metadata
Date: Mon, 04 Sep 2023 12:14:49 +0000
Message-ID: <253254.patch.eedffc8c7fcc@nixpkgs.nixlore.dev>
In-Reply-To: <253254@nixpkgs.nixlore.dev>
References: <253254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253254/commits/eedffc8c7fcc6a32652e539fc5b977b78c544a4c
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/bililiverecorder/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/bililiverecorder/default.nix b/pkgs/servers/bililiverecorder/default.nix
index 5e1b6c304a33c..5999c9d8a41e9 100644
--- a/pkgs/servers/bililiverecorder/default.nix
+++ b/pkgs/servers/bililiverecorder/default.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation {
     description = "A convenient free open source bilibili live recording tool";
     homepage = "https://rec.danmuji.org/";
     changelog = "https://github.com/BililiveRecorder/BililiveRecorder/releases/tag/${version}";
+    mainProgram = "BililiveRecorder";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ zaldnoay ];
     platforms = platforms.unix;
