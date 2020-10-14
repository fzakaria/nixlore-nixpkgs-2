From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stale bot: TL;DR
Date: Wed, 14 Oct 2020 01:55:37 +0000
Message-ID: <100462.patch.cd897dd42a92@nixpkgs.nixlore.dev>
In-Reply-To: <100462@nixpkgs.nixlore.dev>
References: <100462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100462/commits/cd897dd42a92c63d328981eeafcc056078954024
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current text is an imposition on the reader, reformulate to make it short, concise and useful.
---
 .github/STALE-BOT-HELP.md | 40 +++++++++++++++++++++++++++++++++++++++
 .github/stale.yml         | 29 ++++++++++++++--------------
 2 files changed, 55 insertions(+), 14 deletions(-)
 create mode 100644 .github/STALE-BOT-HELP.md

diff --git a/.github/STALE-BOT-HELP.md b/.github/STALE-BOT-HELP.md
new file mode 100644
index 000000000000..85d5580f8f56
--- /dev/null
+++ b/.github/STALE-BOT-HELP.md
@@ -0,0 +1,40 @@
+# Help! The stale-bot hit me.
+
+- If you bother something being marked as stale, just leave a comment. No questions asked.
+- _How to find the right people to ping?_ &rarr; [`git blame`](https://git-scm.com/docs/git-blame) to the rescue or GitHub's history button!
+- As a regular subscriber, you are also invited to take initiative within due reason. Just make sure to coordinate with the author.
+- Lastly, you can always ask for help at [our Discourse Forum](https://discourse.nixos.org/) or at [#nixos' IRC channel](https://webchat.freenode.net/#nixos).
+
+## A few suggestions for PR authors
+
+1. If it is unfinished work and you plan on finishing it some time in the future, please mark the PR as draft.
+2. If you want to abandon this work for whatever reason, please consider closing this PR with a short comment. This might encourage somebody else to pick up your work.
+3. If you want to get things rolling again, first make sure to rebase the PR and have all valid comments addressed.
+4. Then, if you need a review to push things forward, [try this thread](https://discourse.nixos.org/t/prs-in-distress/3604).
+5. If all you need is a merger, check out the git history to find and [request reviews](https://docs.github.com/en/github/collaborating-with-issues-and-pull-requests/requesting-a-pull-request-review) from people who usually merge things in adjacent code.
+
+## A few suggestions for issue authors
+
+1. If this issue is no longer one (either for you, personally, or in general), please consider closing it.
+2. If this might still be an issue, but you don't have a vested interest in promoting it's resolution, please consider closing it while encouraging others to take over and reopen an issue if they care enough.
+3. If you still have interest in pushing this issue, try to ping somebody who you believe might have an interest in the topic. Consider exposing the problem in [our Discourse Forum](https://discourse.nixos.org/).
+4. As in all open source projects, though, by far your best option is to submit a Pull Request that addresses this issue. We :heart: this attitude!
+
+**Memorandum on Closing Issues**
+
+- Closed issues are still around, and people actually _do_ occasionally search closed issues, so nothing at all is lost.
+- They also can be reopened at any time, for example, once you've gained renewed interest in the issue.
+- So, when in doubt, closing mostly helps real human beings to deal with the sheer complexity of the amount of open issues on this project.
+
+## Useful GithHub Label Queries
+
+- [Open PRs with any stale-bot interaction](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+commenter%3Aapp%2Fstale+)
+- [Open PRs with any stale-bot interaction and `2.status: stale`](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+commenter%3Aapp%2Fstale+label%3A%222.status%3A+stale%22)
+- [Open PRs with any stale-bot interaction and NOT `2.status: stale`](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+commenter%3Aapp%2Fstale+-label%3A%222.status%3A+stale%22+)
+- [Open Issues with any stale-bot interaction](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+commenter%3Aapp%2Fstale+)
+- [Open Issues with any stale-bot interaction and `2.status: stale`](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+commenter%3Aapp%2Fstale+label%3A%222.status%3A+stale%22+)
+- [Open Issues with any stale-bot interaction and NOT `2.status: stale`](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+commenter%3Aapp%2Fstale+-label%3A%222.status%3A+stale%22+)
+
+---
+
+<sub>In case this document is outdated, please help us update it with your drive-by contribution. Thanks!</sub>
diff --git a/.github/stale.yml b/.github/stale.yml
index 606d5637cc57..4a6f89863472 100644
--- a/.github/stale.yml
+++ b/.github/stale.yml
@@ -6,36 +6,37 @@ daysUntilClose: false
 # Issues with these labels will never be considered stale
 exemptLabels:
   - "1.severity: security"
+  - "2.status: never-stale"
 # Label to use when marking an issue as stale
 staleLabel: "2.status: stale"
 # Comment to post when marking an issue as stale. Set to `false` to disable
 pulls:
   markComment: |
-    Hello, I'm a bot and I thank you in the name of the community for your contributions.
+    Hello!
 
-    Nixpkgs is a busy repository, and unfortunately sometimes PRs get left behind for too long. Nevertheless, we'd like to help committers reach the PRs that are still important. This PR has had no activity for 180 days, and so I marked it as stale, but you can rest assured it will never be closed by a non-human.
+    Thank you in the name of the community for your contributions.
 
-    If this is still important to you and you'd like to remove the stale label, we ask that you leave a comment. Your comment can be as simple as "still important to me".  But there's a bit more you can do:
+    _Very_ unfortunately sometimes PRs get left behind for too long.
 
-    If you received an approval by an unprivileged maintainer and you are just waiting for a merge, you can @ mention someone with merge permissions and ask them to help. You might be able to find someone relevant by using [Git blame](https://git-scm.com/docs/git-blame) on the relevant files, or via [GitHub's web interface](https://docs.github.com/en/github/managing-files-in-a-repository/tracking-changes-in-a-file). You can see if someone's a member of the [nixpkgs-committers](https://github.com/orgs/NixOS/teams/nixpkgs-committers) team, by hovering with the mouse over their username on the web interface, or by searching them directly on [the list](https://github.com/orgs/NixOS/teams/nixpkgs-committers).
+    - There was no activity on this PR for 180 days.
+    - So I marked it as `2:status: stale`.
+    - I'll never close any Pull Request. Promised.
 
-    If your PR wasn't reviewed at all, it might help to find someone who's perhaps a user of the package or module you are changing, or alternatively, ask once more for a review by the maintainer of the package/module this is about. If you don't know any, you can use [Git blame](https://git-scm.com/docs/git-blame) on the relevant files, or [GitHub's web interface](https://docs.github.com/en/github/managing-files-in-a-repository/tracking-changes-in-a-file) to find someone who touched the relevant files in the past.
-
-    If your PR has had reviews and nevertheless got stale, make sure you've responded to all of the reviewer's requests / questions. Usually when PR authors show responsibility and dedication, reviewers (privileged or not) show dedication as well. If you've pushed a change, it's possible the reviewer wasn't notified about your push via email, so you can always [officially request them for a review](https://docs.github.com/en/github/collaborating-with-issues-and-pull-requests/requesting-a-pull-request-review), or just @ mention them and say you've addressed their comments.
-
-    Lastly, you can always ask for help at [our Discourse Forum](https://discourse.nixos.org/), or more specifically, [at this thread](https://discourse.nixos.org/t/prs-in-distress/3604) or at [#nixos' IRC channel](https://webchat.freenode.net/#nixos).
+    &rarr; [STALE-BOT-HELP](https://github.com/NixOS/nixpkgs/blob/master/.github/STALE-BOT-HELP.md)
 
 issues:
   markComment: |
-    Hello, I'm a bot and I thank you in the name of the community for opening this issue.
+    Hello!
 
-    To help our human contributors focus on the most-relevant reports, I check up on old issues to see if they're still relevant. This issue has had no activity for 180 days, and so I marked it as stale, but you can rest assured it will never be closed by a non-human.
+    Thank you in the name of the community for opening this issue.
 
-    The community would appreciate your effort in checking if the issue is still valid. If it isn't, please close it.
+    _Very_ unfortunately sometimes issues get left behind for too long.
 
-    If the issue persists, and you'd like to remove the stale label, you simply need to leave a comment. Your comment can be as simple as "still important to me". If you'd like it to get more attention, you can ask for help by searching for maintainers and people that previously touched related code and @ mention them in a comment. You can use [Git blame](https://git-scm.com/docs/git-blame) or [GitHub's web interface](https://docs.github.com/en/github/managing-files-in-a-repository/tracking-changes-in-a-file) on the relevant files to find them.
+    - There was no activity on this issue for 180 days.
+    - So I marked it as `2:status: stale`.
+    - I'll never close any issue. Promised.
 
-    Lastly, you can always ask for help at [our Discourse Forum](https://discourse.nixos.org/) or at [#nixos' IRC channel](https://webchat.freenode.net/#nixos).
+    &rarr; [STALE-BOT-HELP](https://github.com/NixOS/nixpkgs/blob/master/.github/STALE-BOT-HELP.md)
 
 # Comment to post when closing a stale issue. Set to `false` to disable
 closeComment: false
