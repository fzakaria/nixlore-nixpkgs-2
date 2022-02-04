From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Nyxt_browser_fails_to_build_on_aarch64-darwin,_`Package_?= =?utf-8?q?=E2=80=98notify-osd-0.9.34=E2=80=99_is_unsupported_on_aarch64-d?= =?utf-8?q?arwin`?=
Date: Fri, 04 Feb 2022 04:40:34 +0000
Message-ID: <150460.c1029628053@nixpkgs.nixlore.dev>
In-Reply-To: <150460@nixpkgs.nixlore.dev>
References: <150460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150460#issuecomment-1029628053
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would try #126082, and you might have to rollback or fix the `webkitgtk` as it is often broken https://hydra.nixos.org/job/nixpkgs/trunk/webkitgtk.x86_64-darwin/all (upstream doesn't run tests for GTK backend on darwin)
