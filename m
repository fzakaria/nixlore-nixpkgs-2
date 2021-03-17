From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] concurrencykit: remove in favor of duplicate libck
Date: Wed, 17 Mar 2021 08:17:17 +0000
Message-ID: <116593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116593
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The expressions were basically the same, except for version.
- Naming: looking at [repology](https://repology.org/project/concurrencykit/versions) it seems that the long name isn't commonly used, so I kept "libck".  It's possibly a little confusing that pname is "ck" but attribute name is "libck".
- Closure: t would be nice to split the outputs, at least to avoid `*.so` draging along all the rest.  But that's a separate thing I'd leave for a later change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116593
base-commit: eba81031491d3e2a66a99b23625e238636f80ddd
