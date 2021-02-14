From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] .github/workflows/labels.yml: label PRs
Date: Sun, 14 Feb 2021 03:36:21 +0000
Message-ID: <113077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113077
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Easier to update when it's in the same repo.
- Labels will be accurate, e.g. `docker` won't be labelled with `documentation`.
- Doesn't require a redeploy of ofborg to pick up changes.

This will need to be merged after the labels are removed from `config.public.json` in ofborg and it is redeployed, I'll open a PR to do that if this one is accepted.

This will only affect labels that are listed here so the behaviour of manual and other `ofborg` labels (e.g. `rebuilds`, `security`, etc) will remain the same as it is currently.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113077
base-commit: 0c3514f7821e1de0c012129d9770fe9254a08d8c
