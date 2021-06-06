From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add the -a param to the docs
Date: Sun, 06 Jun 2021 19:45:25 +0000
Message-ID: <126001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126001
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch utility does not understand git formatted patches.
For text files, there is no problem, but binary files use a format patch doesn't understand.

The -a param makes git diff put binary files into the patch in
raw format that can be understood by the patch tool.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126001
base-commit: dc8af36c452166046df5a30b668e79fbbee734c5
