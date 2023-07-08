From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] GNOME updates 2023-07-04
Date: Sat, 08 Jul 2023 15:40:44 +0000
Message-ID: <241586.c1627384519@nixpkgs.nixlore.dev>
In-Reply-To: <241586@nixpkgs.nixlore.dev>
References: <241586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241586#issuecomment-1627384519
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The flaky `test_headset_hotplug` upower [test failure](https://logs.ofborg.org/?key=nixos/nixpkgs.241586&attempt_id=b75b7646-ac56-4a28-9fde-e71ca1453795) is hopefully fixed in [this commit](https://gitlab.freedesktop.org/upower/upower/-/commit/f8fe036331cd9f59ab87aee839afc3893a7463a9) so we probably need 1.90.2

That version requires newer libgudev #241939, dropped upower bump for now.

> * Haven't looked at the lib2geom thing yet

Dropped for now.

**Edit:** Reported the test failng on aarch64-linux in https://gitlab.com/inkscape/lib2geom/-/issues/63 and the build failure with Clang in https://gitlab.com/inkscape/lib2geom/-/issues/62
