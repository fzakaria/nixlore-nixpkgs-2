From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/paperless: use python from pkg for gunicorn
Date: Mon, 12 Sep 2022 07:25:52 +0000
Message-ID: <190888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190888
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
This ensures that a compatible `gunicorn` is used when `pkg` is overridden.

Potentially fixes #190850 (needs backport).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/190888
base-commit: 71bd9f638c10bd9f9c1f207b2475aab04f50e9e6
