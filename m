From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.mypy-boto3-iotsecuretunneling: init at 1.28.36
Date: Mon, 02 Oct 2023 21:55:17 +0000
Message-ID: <258679.patch.921c548348c8@nixpkgs.nixlore.dev>
In-Reply-To: <258679@nixpkgs.nixlore.dev>
References: <258679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258679/commits/921c548348c8469442f03b91eb1e4a0ec2cddaff
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 2 ++
 pkgs/top-level/python-packages.nix                     | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4715a218588f..84431318fad4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -368,6 +368,8 @@ rec {
 
   mypy-boto3-iotfleetwise = buildMypyBoto3Package "iotfleetwise" "1.28.57" "sha256-KE8Q0jmXGhRAD3SmioxKVabyM0zLQEvhzogGEAMGvtU=";
 
+  mypy-boto3-iotsecuretunneling = buildMypyBoto3Package "iotsecuretunneling" "1.28.36" "sha256-ANWiAgtmQCchCYvPPXUGdUHYLJOCoQAsFz8ybpZSceg=";
+
   mypy-boto3-s3 = buildMypyBoto3Package "s3" "1.28.55" "sha256-sAiAn0SOdAdQEtT8VLAXbeC09JvDjjneMMoOdk63UFY=";
 
   mypy-boto3-xray = buildMypyBoto3Package "xray" "1.28.47" "sha256-1OiTpbaBm2aAls4A7ZaZBNAM8DTRuQcwNKJDq3lOKMY=";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd2918fd8c45..94b58d6a00f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7407,6 +7407,8 @@ self: super: with self; {
 
     mypy-boto3-iotfleetwise
 
+    mypy-boto3-iotsecuretunneling
+
     mypy-boto3-s3
 
     mypy-boto3-xray
