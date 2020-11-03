From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/37] treewide: buildPython*: use requiredPythonModules instead of propagatedBuildInputs
Date: Tue, 03 Nov 2020 11:05:29 +0000
Message-ID: <102613.patch.100bde9e8063@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/100bde9e806356a61d7485ebaa8c49cb275ca8d0
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python packages should now use `requiredPythonModules` to declare their
runtime dependencies.

Note in some cases there may have been good reasons to put a non-Python
package in `propagatedBuildInputs`. In that case, a manual change needs
to be made to put that package back into `propagatedBuildInputs`.
---
[nixlore: this commit changes 3005 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/100bde9e806356a61d7485ebaa8c49cb275ca8d0.patch
