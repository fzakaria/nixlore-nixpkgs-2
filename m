From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_adwaita-qt:_dark_theme_for_Qt_applications_doesn=E2=80=99t_?= =?utf-8?q?work_on_NixOS_20.09?=
Date: Mon, 14 Sep 2020 22:34:16 +0000
Message-ID: <98009.c692349117@nixpkgs.nixlore.dev>
In-Reply-To: <98009@nixpkgs.nixlore.dev>
References: <98009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98009#issuecomment-692349117
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is probably related to the fact that we now use Qt 5.12 on 20.09 because that has a support period lasting for the duration of the releases (while the version in unstable doesn't) I'm thinking this commit was in the qt version in unstable https://github.com/qt/qtbase/commit/7218665699e31ac8eebab17afd684d1a56d12ac3, but with the version of qt in 20.09 it doesn't have this patch. This is just a guess because all the versions mentioned in the bug reports https://bugreports.qt.io/browse/QTBUG-86362 https://bugreports.qt.io/browse/QTBUG-85469 make me think the version in 20.09 shouldn't have this issue.
