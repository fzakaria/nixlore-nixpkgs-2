From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix gmic-qt 3.2.0 build
Date: Wed, 25 Jan 2023 09:44:47 +0000
Message-ID: <212563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212563
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We broke gmic-qt during the https://github.com/NixOS/nixpkgs/pull/211600 bump.

After contacting upstream, it seems like the cmake build is not maintained anymore: https://github.com/c-koi/gmic-qt/issues/171#issuecomment-1403332887. They migrated to `qmake`.

We should align with them and rewrite a qmake derivation for gmic-qt.

Edit: jtojnar advise not to migrate to qmake but instead fix the cmake issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212563
