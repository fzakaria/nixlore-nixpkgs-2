From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Tue, 27 Apr 2021 12:46:41 +0000
Message-ID: <117081.c827578764@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-827578764
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dropped the file-roller 3.39.1 commit to avoid conflict with 3.38.1 from master. Could you please check if that version is okay?

Unfortunately it didn't help. It helps having `unzip` or `p7zip` installed on the system.
It seems that the issue is much deeper in gnome libraries... and you reported it yourself here: https://gitlab.gnome.org/GNOME/file-roller/-/issues/40 ... I'm not knowledgeable enough but it might have roots in glib https://gitlab.gnome.org/GNOME/glib/-/issues/249
With that being said I do not know how to fix this issue.
