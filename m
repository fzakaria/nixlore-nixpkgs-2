From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_adwaita-qt:_dark_theme_for_Qt_applications_doesn=E2=80=99t_?= =?utf-8?q?work_on_NixOS_20.09?=
Date: Thu, 17 Sep 2020 13:56:53 +0000
Message-ID: <98009.c694253453@nixpkgs.nixlore.dev>
In-Reply-To: <98009@nixpkgs.nixlore.dev>
References: <98009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98009#issuecomment-694253453
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you need to set `QT_STYLE_OVERRIDE` at all? The QPA plugin (`qgtk3` in this case) is supposed to use the current theme. `QT_STYLE_OVERRIDE` shouldn't be set to the GTK theme name anyway; that's used to force a particular _built-in_ Qt style.
