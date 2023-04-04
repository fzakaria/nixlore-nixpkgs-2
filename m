From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gmic: 3.2.2 -> 3.2.3
Date: Tue, 04 Apr 2023 22:11:37 +0000
Message-ID: <224695.r1371860654@nixpkgs.nixlore.dev>
In-Reply-To: <224695@nixpkgs.nixlore.dev>
References: <224695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224695#pullrequestreview-1371860654
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds all look fine, and simple testing (x86_64-linux) of gmic-qt and the GIMP plugin shows everything seems to work as expected

---

Result of `nixpkgs-review pr 224695` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- cimg
- cimg.doc
- darktable
- gimp-with-plugins
- gimpPlugins.gmic
- gmic
- gmic-qt
- gmic.dev
- gmic.lib
- gmic.man
- imgcat
- openroad
- phash
- photoprism

---

Result of `nixpkgs-review pr 224695` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- openroad

  13 packages built:

- cimg
- cimg.doc
- darktable
- gimp-with-plugins
- gimpPlugins.gmic
- gmic
- gmic-qt
- gmic.dev
- gmic.lib
- gmic.man
- imgcat
- phash
- photoprism

---

Result of `nixpkgs-review pr 224695` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- gimp-with-plugins

  11 packages built:

- cimg
- cimg.doc
- darktable
- gimpPlugins.gmic
- gmic
- gmic-qt
- gmic.dev
- gmic.lib
- gmic.man
- imgcat
- phash

---

Result of `nixpkgs-review pr 224695` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- gimp-with-plugins

  11 packages built:

- cimg
- cimg.doc
- darktable
- gimpPlugins.gmic
- gmic
- gmic-qt
- gmic.dev
- gmic.lib
- gmic.man
- imgcat
- phash

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
