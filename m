From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/workflows/merge-staging.yml: Include branch in comment
Date: Thu, 13 May 2021 11:01:32 +0000
Message-ID: <122814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122814
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

If I receive the mail notification that staging(-next) merge failed, I either need to check `git log staging-next` or click the action run link to find out where should I resolve the conflict.

To save time, let’s include the information about which step failed right in the comment.

###### Things done

Tested in: https://github.com/jtojnar/repro/issues/2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122814
base-commit: 5687a345be5806c3ba6fc3ca33b38525f28c905a
