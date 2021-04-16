From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Fri, 16 Apr 2021 08:42:46 +0000
Message-ID: <117081.c821021246@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-821021246
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, I've been running it as a daily driver on my personal laptop for the last week without much issue - I had one non-reproducible instance of logging in taking a very long time, but without anything in the logs, so... :woman_shrugging: 

We might want to revert librsvg and bump it to 2.50.4 instead? Right now it's on unstable, and afaict 2.50.x is still used for the GNOME 40 release, based on build-meta.
