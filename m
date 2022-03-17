From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] labeler: don't use path-based labeling for BSD
Date: Thu, 17 Mar 2022 14:58:43 +0000
Message-ID: <164604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164604
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes


ofborg labels the bsd and darwin platforms based on the title, which
conflicts with the labeler action's `sync-labels` setting (if no paths
are changed, it'll remove the label).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164604
base-commit: dd207d6bda55605113fc20ebd0c8ab6fb0fa60c9
