From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_adwaita-qt:_dark_theme_for_Qt_applications_doesn=E2=80=99t_?= =?utf-8?q?work_on_NixOS_20.09?=
Date: Tue, 15 Sep 2020 10:06:46 +0000
Message-ID: <98009.c692615060@nixpkgs.nixlore.dev>
In-Reply-To: <98009@nixpkgs.nixlore.dev>
References: <98009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98009#issuecomment-692615060
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like the `qgtk3` style plugin isn't being loaded. Could you try running with `QT_DEBUG_PLUGINS=1` set in the environment?
