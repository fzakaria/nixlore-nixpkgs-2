From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Patch chromium to search for extensions from $CHROMIUM_EXTENSION_DIRECTORY instead of /usr/share/chromium/extensions
Date: Mon, 22 Aug 2022 16:27:50 +0000
Message-ID: <187899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187899
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See title. This would allow for declarative installation of chromium extensions. This is a patch stolen from guix, find it [here.](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/patches/ungoogled-chromium-extension-search-path.patch)

I will make a PR where I will _only_ add the patch to the chromium derivation. So if a nix user wants to declaratively install extensions, they'll have to make a wrapper drv and provide it with the CHROMIUM_EXTENSION_DIRECTORY variable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187899
