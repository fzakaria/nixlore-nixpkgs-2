From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] clarify how removal happens
Date: Sun, 20 Aug 2023 12:59:07 +0000
Message-ID: <250344.patch.10e3f2c7df0c@nixpkgs.nixlore.dev>
In-Reply-To: <250344@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344/commits/10e3f2c7df0c50f47bdbb3029d475642c77b1246
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/README.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index 60a72f51ed4a..2d91b22ea2ab 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -4,7 +4,6 @@ Unlike other packaging ecosystems, the maintainer doesn't have exclusive
 control over the packages and modules they maintain. This more fluid approach
 is one reason why we scale to so many packages.
 
-
 ## Definition and role of the maintainer
 
 The main responsibility of a maintainer is to keep the packages they maintain
@@ -38,6 +37,9 @@ The inactivity measure is currently not strictly enforced. We would typically
 look at it if we notice that the author hasn't reacted to package-related
 notifications for more than 3 months.
 
+Removing the maintainer happens by making a PR on the package, adding that
+person as a reviewer, and then waiting a week for a reaction.
+
 The maintainer is welcome to come back at any time.
 
 ### Tools for maintainers
