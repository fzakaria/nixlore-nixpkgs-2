From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/stale.yml: quote labels
Date: Mon, 01 Jun 2020 00:17:08 +0000
Message-ID: <89278.patch.83ad0f5a9968@nixpkgs.nixlore.dev>
In-Reply-To: <89278@nixpkgs.nixlore.dev>
References: <89278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89278/commits/83ad0f5a9968b221ff4c51b2978b909cd2fa5057
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/stale.yml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/.github/stale.yml b/.github/stale.yml
index bf47ba3c25b4..f8bd7182a646 100644
--- a/.github/stale.yml
+++ b/.github/stale.yml
@@ -1,12 +1,13 @@
+# Configuration for probot-stale - https://github.com/probot/stale
 # Number of days of inactivity before an issue becomes stale
 daysUntilStale: 180
 # Number of days of inactivity before a stale issue is closed
 daysUntilClose: false
 # Issues with these labels will never be considered stale
 exemptLabels:
-  - 1.severity: security
+  - "1.severity: security"
 # Label to use when marking an issue as stale
-staleLabel: 2.status: stale
+staleLabel: "2.status: stale"
 # Comment to post when marking an issue as stale. Set to `false` to disable
 markComment: >
   Thank you for your contributions.
