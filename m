From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Tue, 22 Feb 2022 09:55:18 +0000
Message-ID: <160343.c1047617383@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1047617383
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is missing `gtk_widget_show(dialog)` here: https://gitlab.gnome.org/GNOME/gnome-bluetooth/-/blob/1123a3d41c3dd5b1b0a9abe731178d8202cf3fc4/sendto/main.c#L700

But then, when I select a file, it crashes.
