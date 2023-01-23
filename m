From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/optionsToDocbook.py: Add docbook ns for when the appendix tag is omitted
Date: Mon, 23 Jan 2023 18:25:55 +0000
Message-ID: <212289.patch.34ec26ddce91@nixpkgs.nixlore.dev>
In-Reply-To: <212289@nixpkgs.nixlore.dev>
References: <212289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212289/commits/34ec26ddce9107cc87fa81301826556c952e5265
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-options-doc/optionsToDocbook.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/make-options-doc/optionsToDocbook.py b/nixos/lib/make-options-doc/optionsToDocbook.py
index 770898735862..021623d10a7a 100644
--- a/nixos/lib/make-options-doc/optionsToDocbook.py
+++ b/nixos/lib/make-options-doc/optionsToDocbook.py
@@ -306,6 +306,7 @@ if OTD_DOCUMENT_TYPE == 'appendix':
     print("""  <title>Configuration Options</title>""")
 print(f"""<variablelist xmlns:xlink="http://www.w3.org/1999/xlink"
                         xmlns:nixos="tag:nixos.org"
+                        xmlns="http://docbook.org/ns/docbook"
              xml:id="{OTD_VARIABLE_LIST_ID}">""")
 
 for name in keys:
