From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manual: fix mismatched tags
Date: Sat, 05 Dec 2020 22:39:26 +0000
Message-ID: <106023.patch.8aba5d33cb64@nixpkgs.nixlore.dev>
In-Reply-To: <106023@nixpkgs.nixlore.dev>
References: <106023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106023/commits/8aba5d33cb64a55bde30911a88444ba2b775b307
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was causing nixos-rebuild failures in nixos-manual-combined
---
 nixos/doc/manual/release-notes/rl-2103.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
index 87a99f9ac8e7..ffb00aa0362e 100644
--- a/nixos/doc/manual/release-notes/rl-2103.xml
+++ b/nixos/doc/manual/release-notes/rl-2103.xml
@@ -32,7 +32,7 @@
      <link xlink:href="https://github.com/NixOS/nixpkgs/issues/82263">finnally</link>
      packaged, along with a rewrite to the Nix expressions, allowing users to
      override the features upstream supports selecting to compile or not to.
-     Additionally, the attribute <code>gnuradio<code> and <code>gnuradio3_7<code>
+     Additionally, the attribute <code>gnuradio</code> and <code>gnuradio3_7</code>
      now point to an externally wrapped by default derivations, that allow you to
      also add `extraPythonPackages` to the Python interpreter used by GNURadio.
      Missing environmental variables needed for operational GUI were also added
