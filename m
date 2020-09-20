From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_adwaita-qt:_dark_theme_for_Qt_applications_doesn=E2=80=99t_?= =?utf-8?q?work_on_NixOS_20.09?=
Date: Sun, 20 Sep 2020 16:54:36 +0000
Message-ID: <98009.c695809460@nixpkgs.nixlore.dev>
In-Reply-To: <98009@nixpkgs.nixlore.dev>
References: <98009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98009#issuecomment-695809460
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, here is how you fix it for **Qt4** (not for Qt5):
https://github.com/unclechu/nixos-config/commit/107122278d75c2a21a1b7f519e8a384b3467f270
For instance `keepassx` uses **Qt4**.
