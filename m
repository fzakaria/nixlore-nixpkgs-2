From: "Marius Schmidt" <63499838+hotlineguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adding myself to the maintainers-list, this time with a seperate commit
Date: Thu, 17 Sep 2020 07:08:16 +0000
Message-ID: <98147.patch.c9481a52bafc@nixpkgs.nixlore.dev>
In-Reply-To: <98147@nixpkgs.nixlore.dev>
References: <98147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98147/commits/c9481a52bafcab70a04059c47a8d1f3fbfc8e255
X-GitHub-Login: hotlineguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. -->

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1ed9f5aea2e3..70b0c2e3e418 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9610,4 +9610,10 @@
       fingerprint = "F1C5 760E 45B9 9A44 72E9  6BFB D65C 9AFB 4C22 4DA3";
     }];
   };
+  hotlineguy = {
+    name = "Marius Schmidt";
+    email = "63499838+hotlineguy@users.noreply.github.com";
+    github = "hotlineguy";
+    githubId = 63499838;
+  };
 }
