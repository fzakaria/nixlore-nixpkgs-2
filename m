From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_qt6.qtwebengine:_correct_how_NIX=5FBUILD=5FCORE?= =?utf-8?q?S_is_propagated_to_the_gn_=E2=80=A6?=
Date: Sun, 16 Oct 2022 04:29:58 +0000
Message-ID: <196224.c1279889063@nixpkgs.nixlore.dev>
In-Reply-To: <196224@nixpkgs.nixlore.dev>
References: <196224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196224#issuecomment-1279889063
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to update the ninja setup hook in a future PR to append this to `NINJAFLAGS` instead of only doing it when it invokes it? That way it'd help for other projects which have cmake invoking ninja like this one.

https://github.com/NixOS/nixpkgs/blob/0badfc4936de7a895165ca170b422c443ca7e289/pkgs/development/tools/build-managers/ninja/setup-hook.sh#L8
