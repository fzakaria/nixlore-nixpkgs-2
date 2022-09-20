From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] doc: add documentation
Date: Tue, 20 Sep 2022 10:25:52 +0000
Message-ID: <192058.patch.b4ca47807fcc@nixpkgs.nixlore.dev>
In-Reply-To: <192058@nixpkgs.nixlore.dev>
References: <192058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192058/commits/b4ca47807fcc84eaf16849b35ec608d52ccd5a0e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../contributing-to-documentation.chapter.md  | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
index 81482523cd0e..698bc63daf1c 100644
--- a/doc/contributing/contributing-to-documentation.chapter.md
+++ b/doc/contributing/contributing-to-documentation.chapter.md
@@ -120,3 +120,34 @@ Additional syntax extensions are available, though not all extensions can be use
   > :   green fruit with red flesh
 
 For contributing to the legacy parts, please see [DocBook: The Definitive Guide](https://tdg.docbook.org/) or the [DocBook rocks! primer](https://web.archive.org/web/20200816233747/https://docbook.rocks/).
+
+## Diagrams
+
+Diagrams are provided to contextualize the amount of information and processes
+into something more visual.
+
+The diagrams are generated using [Plantuml][plantuml website] and the sources
+are available in this repository, in `doc/diagrams`. Find plethora of examples
+and documentation also on the [Plantuml][plantuml website].
+
+The procedure to submit changes for these diagrams follow the usual process with
+Github pull-requests including the relevant changes except that pull-requests
+must include a link to the updated diagram using the web interface from
+[Plantuml][plantuml web interface website] or [Planttext][planttext website] so
+we can visually review the new changes.
+
+To render diagrams locally use
+
+```shell
+nix-shell '<nixpkgs>' --pure -p plantuml --run "plantuml path/to/diagram.plantuml"
+```
+
+Or if you're using flake
+
+```
+nix run nixpkgs#plantuml path/to/diagram.plantuml
+```
+
+[plantuml website]: https://plantuml.com/
+[plantuml web interface website]: https://www.plantuml.com/plantuml/
+[planttext website]: https://planttext.com/
