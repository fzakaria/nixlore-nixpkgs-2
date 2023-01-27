From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-support/cc-wrapper:_pass_in_non-existent_?= =?utf-8?q?--sysroot=3D_to_untangle=E2=80=A6?=
Date: Fri, 27 Jan 2023 17:26:40 +0000
Message-ID: <210004.c1406822111@nixpkgs.nixlore.dev>
In-Reply-To: <210004@nixpkgs.nixlore.dev>
References: <210004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210004#issuecomment-1406822111
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rmlint` exposes something that look like a `glib` underlinking bug (and the fix will likely be in `glib`). If `glib` rebuild is already big we can revert this change and take the full hit of rebuilding everything again.

Will have a more detailed look in 1-2 hours to see how I broke `glib` / `rmlint`.
