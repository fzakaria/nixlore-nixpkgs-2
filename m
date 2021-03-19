From: "Katharina Fey" <kookie@spacekookie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix code formatting
Date: Fri, 19 Mar 2021 12:38:52 +0000
Message-ID: <116840.patch.29df3bc24cd8@nixpkgs.nixlore.dev>
In-Reply-To: <116840@nixpkgs.nixlore.dev>
References: <116840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116840/commits/29df3bc24cd80e5a13f866f639e5d7f4c47b643e
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 020201d08665..7789ef857ee5 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -146,6 +146,7 @@ where they are known to differ. But there are ways to customize the argument:
        rustc.platform = { foo = ""; bar = ""; };
      };
    }
+   ```
    will result in:
    ```shell
    --target /nix/store/asdfasdfsadf-thumb-crazy.json # contains {"foo":"","bar":""}
