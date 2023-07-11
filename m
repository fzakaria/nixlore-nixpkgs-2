From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add instructions for reviewer in PR template
Date: Tue, 11 Jul 2023 00:15:09 +0000
Message-ID: <242733.patch.b3b30c769d22@nixpkgs.nixlore.dev>
In-Reply-To: <242733@nixpkgs.nixlore.dev>
References: <242733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242733/commits/b3b30c769d22ddeb366d638867f770d98ef1311d
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE.md | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 4fb4c0f68f9b..52d2ee6b81bc 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -28,6 +28,26 @@ For new packages please briefly describe the package or provide a link to its ho
   - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
 - [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
 
+###### Getting started with reviewing this package
+
+<!--
+Put in this section any additional comment that might help potential reviewers to review your PR. Describe for instance:
+- If you expect the PR to be simple to review or not (say if it's just a simple package update with few dependencies, or a package with many dependencies that have high chances to cause breakage). This can help reviewiers to easily identify PR that can be merged quickly.
+- The instructions to check if the bug is fixed etc, which binary should be used to start the program, which command can be run to check basic functionalities... This can help people unexperienced with the software to get started.
+Make sure to update the placeholders in the intructions below (in upper case letter). Note that you might need to first submit the PR and then edit it to change PUT_HERE_THE_PR_NUMBER_CF_URL.
+-->
+
+To start reviewing this PR, you can first run [nixpkgs-review](https://github.com/Mic92/nixpkgs-review):
+```
+$ # first cd to a clone of nixpkgs, or clone it, e.g. in your $HOME: git clone https://github.com/NixOS/nixpkgs
+$ nix run nixpkgs#nixpkgs-review -- pr PUT_HERE_THE_PR_NUMBER_CF_URL
+```
+
+Then, basic functionalities can be tested using:
+```
+$ ./result/YOUR_PROGRAM/bin/YOUR_BINARY
+```
+
 <!--
 To help with the large amounts of pull requests, we would appreciate your
 reviews of other pull requests, especially simple package updates. Just leave a
