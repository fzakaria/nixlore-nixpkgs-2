From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improper use of meson features in upstream package phoc
Date: Sat, 20 Jun 2020 17:07:54 +0000
Message-ID: <91181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91181
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to report this upstream as improper use of meson features. Either they should switch to a boolean, or use the opposite (like `system-wlroots`) so that `-Dauto_features=enabled` works as excepted. https://mesonbuild.com/Build-options.html#features

_Originally posted by @jtojnar in https://github.com/NixOS/nixpkgs/pull/88767#discussion_r433545052

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91181
