From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] makeWrapper: add `--chdir` and migrate most uses of `--run cd`
Date: Fri, 18 Mar 2022 17:38:36 +0000
Message-ID: <164746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164746
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted from https://github.com/NixOS/nixpkgs/pull/164163 since this is a harmless change that requires a mass rebuild, so that we can see more clearly what needs to be rebuilt after https://github.com/NixOS/nixpkgs/pull/164163.

~The change makes sense independently of that PR though, as it's a good idea to crash early if `cd` fails.~ Never mind that, forgot we were using `-e`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164746
base-commit: e4795ec1d79868478b3e157b49e72e696455efc9
