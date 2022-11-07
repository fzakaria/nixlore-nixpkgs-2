From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lispPackages_new: change the api to just `mkLisp`
Date: Mon, 07 Nov 2022 02:03:38 +0000
Message-ID: <199955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199955
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it more in line with e.g. `python.pkgs`, `python.withPackages` etc.

Now to use it:

`sbcl.pkgs.alexandria`
`sbcl.withPackages (ps: [ ps.alexandria ])`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199955
base-commit: 0b0a8153eb0a88353dbf5aa3ee97bc2e2d46dfde
