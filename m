From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm: TODO: Update maintainers and add an update script
Date: Fri, 16 Oct 2020 13:17:25 +0000
Message-ID: <100725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100725
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ggreif @DieGoldeneEnte would you be interested to add yourself as maintainers for LLVM? IMO that would make sense since you've e.g. taken care of adding LLVM 10 and 11 and might be interested to get notified of changes from other users. Though in case you don't want to quickly review PRs or be cc'ed on issues it would make less sense (but being in `meta.maintainers` doesn't require that much commitment). I'll probably add myself as maintainer as well so that I get notified of new PRs (due to Chromium I often have to review/merge them anyway; at least in the case of new releases).

And I was wondering if there's already a way to automatically update the hashes after new releases. If not that would be great to have. I could probably extend my hacky script to verify the hashes so that it can update them as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100725
