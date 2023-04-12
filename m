From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] submitting-changes.chapter.md: explain *why* we have three branches
Date: Wed, 12 Apr 2023 17:26:16 +0000
Message-ID: <225920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225920
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual does an okay job of explaining the rules for each of the three development branches, but really doesn't give any intuition as to why there are three (why not four? or two?) or how we got where we are today.  This commit tries to fix that.

I have also removed the term "stabilization" from the arc labels. This vague term is not defined anywhere, and does communicate any useful information without a longer explanation.  Therefore it is not appropriate for use in a diagram.

![screenshot-20230412-103006](https://user-images.githubusercontent.com/54836058/231537261-46fcff57-6c3c-42df-a8fa-4cff3c368db2.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225920
base-commit: 3da3074f5cbd215eb509d107c10dec9693b525b1
