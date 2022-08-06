From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP
Date: Sat, 06 Aug 2022 02:44:15 +0000
Message-ID: <185343.patch.add9e6054c72@nixpkgs.nixlore.dev>
In-Reply-To: <185343@nixpkgs.nixlore.dev>
References: <185343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185343/commits/add9e6054c720b0bb030fcd54b2fe3613171b536
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/msmtp/paths.patch | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/applications/networking/msmtp/paths.patch b/pkgs/applications/networking/msmtp/paths.patch
index 72e1ecce8807..1a62aa4caed1 100644
--- a/pkgs/applications/networking/msmtp/paths.patch
+++ b/pkgs/applications/networking/msmtp/paths.patch
@@ -25,15 +25,6 @@ index 1b39fc6..4baa19b 100755
  ## ======================================================================================
  
  ## msmtpq can use the following environment variables :
-@@ -108,7 +111,7 @@ LOG=~/log/msmtp.queue.log
- ##
- #EMAIL_CONN_NOTEST=y                 # deprecated ; use below var
- #EMAIL_CONN_TEST={x| |p|P|n|s}       # see settings above for EMAIL_CONN_TEST
--EMAIL_CONN_TEST=n
-+EMAIL_CONN_TEST=${MSMTP_CONN_TEST:-n}
- #EMAIL_QUEUE_QUIET=t
- ## ======================================================================================
- 
 @@ -138,6 +141,7 @@ on_exit() {                          # unlock the queue on exit if the lock was
  ## display msg to user, as well
  ##
