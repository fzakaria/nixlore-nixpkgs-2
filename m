From: "Joseph Heyburn" <34041368+jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add spaces around condition
Date: Mon, 29 Aug 2022 18:51:17 +0000
Message-ID: <188843.patch.f6e4d996f0f9@nixpkgs.nixlore.dev>
In-Reply-To: <188843@nixpkgs.nixlore.dev>
References: <188843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188843/commits/f6e4d996f0f9d60a6f343c7f4d3a377e2bb699ec
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/healthchecks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
index 19f9859c8243..c7d66686f3d9 100644
--- a/pkgs/servers/web-apps/healthchecks/default.nix
+++ b/pkgs/servers/web-apps/healthchecks/default.nix
@@ -74,7 +74,7 @@ py.pkgs.buildPythonApplication rec {
         with open(SUPERUSER_PASSWORD_FILE, "r") as file:
             SUPERUSER_PASSWORD = file.readline()
     if SUPERUSER_EMAIL and SUPERUSER_PASSWORD:
-        if User.objects.filter(email=SUPERUSER_EMAIL).count()==0:
+        if User.objects.filter(email=SUPERUSER_EMAIL).count() == 0:
             user = _make_user(SUPERUSER_EMAIL);
             user.set_password(SUPERUSER_PASSWORD);
             user.is_staff = True;
