From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manual: fix html `<p>` tag closure
Date: Wed, 28 Jun 2023 11:52:02 +0000
Message-ID: <240327.patch.246000e99661@nixpkgs.nixlore.dev>
In-Reply-To: <240327@nixpkgs.nixlore.dev>
References: <240327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240327/commits/246000e99661426c937d5d9468fe0783172c0a2d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
index d14b4f5d29bf..ef81e4d7e1ab 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -409,7 +409,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             ]
             examples = (
                 '<div class="list-of-examples">'
-                '<p><strong>List of Examples</strong><p>'
+                '<p><strong>List of Examples</strong></p>'
                 f'<dl>{"".join(examples_entries)}</dl>'
                 '</div>'
             )
