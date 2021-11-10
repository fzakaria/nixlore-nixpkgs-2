From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_pidgin-with-plugins:_fix_evaluation_failure_in_?= =?utf-8?q?use_of_non-existent_'m=E2=80=A6?=
Date: Wed, 10 Nov 2021 19:29:15 +0000
Message-ID: <145321.c965670607@nixpkgs.nixlore.dev>
In-Reply-To: <145321@nixpkgs.nixlore.dev>
References: <145321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145321#issuecomment-965670607
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see that both are aliases and are now broken: `pkgs/top-level/aliases.nix:  pidgin-with-plugins = pidgin; # added 2016-06`
