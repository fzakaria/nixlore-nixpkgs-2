From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_modemmanager:_1.18.12_=E2=86=92_1.20.4?=
Date: Sun, 12 Feb 2023 17:38:05 +0000
Message-ID: <214086.c1427089481@nixpkgs.nixlore.dev>
In-Reply-To: <214086@nixpkgs.nixlore.dev>
References: <214086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214086#issuecomment-1427089481
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can set `-Ddbus_policy_dir` to fix D-Bus file installation, but the new example files can't be disabled.  I've opened an [upstream MR](https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/merge_requests/966) to add an option to disable installing those.
