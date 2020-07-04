From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stale-bot: Make its message more instructive
Date: Sat, 04 Jul 2020 09:54:30 +0000
Message-ID: <92254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92254
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Address the comments the stale bot got at https://github.com/NixOS/rfcs/pull/51 after it's deployment.

I know the stale bot is using the same message for both issues and PRs. My suggestion improve the bot's message for PRs, and it's not suitable for issues. I hope it's possible to configure a different message for PRs vs issues and I think we can't find a single message that will fit both cases. This message is also longer, but I think it explains better what's the situation and it gives better suggestions as to what can be done. Also, it gives less of an impression that it's the PR's author's fault that their PR was marked as stale. Other improvements include the bot saying that it won't close the PR, along with a fix to the link to IRC (I'm not sure if it was rendered as expected before :/).

EDIT: I removed the copy of it rendered as it will change often now along with reviews.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92254
base-commit: ffbbdf247a14808307ef558d71afca4ac364c795
