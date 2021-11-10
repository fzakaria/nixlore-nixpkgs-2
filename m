From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_pidgin-with-plugins:_fix_evaluation_failure_in_?= =?utf-8?q?use_of_non-existent_'m=E2=80=A6?=
Date: Wed, 10 Nov 2021 18:51:08 +0000
Message-ID: <145321.c965640097@nixpkgs.nixlore.dev>
In-Reply-To: <145321@nixpkgs.nixlore.dev>
References: <145321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145321#issuecomment-965640097
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally this should be evaluated, too so that regressions are found. As long as ofborg reports 0 rebuilds they can't be found.

Made wrapper creation code unconditional. That should prevent wrapper instance from bit rot.
