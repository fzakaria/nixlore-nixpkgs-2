From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.tar:_2.0.1_=E2=86=92_2.2.2?=
Date: Thu, 05 Jan 2023 02:49:54 +0000
Message-ID: <209021.c1371715497@nixpkgs.nixlore.dev>
In-Reply-To: <209021@nixpkgs.nixlore.dev>
References: <209021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209021#issuecomment-1371715497
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please squash the two commits when merging (to whoever takes care of merging this PR).

If you have access to the CLI, you can do that by running `git rebase -i HEAD~3`. Change the 5307f198f012cce75935a5fb32a401afe10bc229 commit's command to `squash`, then write the file and close your text editor. After that, run `git push -f` to force update your branch.
