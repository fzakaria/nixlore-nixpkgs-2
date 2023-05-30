From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk:_2.40.1_=E2=86=92_2.40.2?=
Date: Tue, 30 May 2023 13:16:30 +0000
Message-ID: <234924.r1450915056@nixpkgs.nixlore.dev>
In-Reply-To: <234924@nixpkgs.nixlore.dev>
References: <234924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234924#pullrequestreview-1450915056
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes to CMake files and diff looks good. We have `PATH` × `HOST_PATH` distinction but it does not look like the build system supports it so explicit flags are necessary.

Pre-emptively marking as security-critical.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
