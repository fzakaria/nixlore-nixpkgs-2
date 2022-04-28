From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fluxcd: update script improved v1
Date: Thu, 28 Apr 2022 14:00:00 +0000
Message-ID: <170782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170782
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fluxcd: update script improved v1

* optional `git` flag: executes commit on it's own (useful to skip steps when manually bumping package)
* doesn't run nix-build if update is not necessary
* better path logic

Note: This package is already outdated, fluxcd 2.29.5 is out, if this gets merged sooner it can be promptly tested in practice. Logs at:
https://r.ryantm.com/log/updatescript/fluxcd/

Addendum:
Usually I wouldn't bother improving this script further but this application is releasing too often and it warns when outdated, gets annoying. Ideally we could automatically bump these packages without needing intervention. So we can actually focus on tests instead of bumping it. I guess if upstream does something unsafe, we wouldn't notice anyway, I don't read upstream source code. Do you? Let me know of thoughts on this. Seeking a solution to this daily routine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170782
base-commit: 84a384509d21f470938a121669a580b20c62adf0
