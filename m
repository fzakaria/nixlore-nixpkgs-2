From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Jazz=C2=B2_Resurrection_(run_Jazz_Jackrabbit_2)?=
Date: Thu, 17 Nov 2022 13:47:22 +0000
Message-ID: <189179.c1318664209@nixpkgs.nixlore.dev>
In-Reply-To: <189179@nixpkgs.nixlore.dev>
References: <189179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189179#issuecomment-1318664209
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bump, it's now in C++ and uses CMake. It might need patching to allow loading assets/content from directory like `~/.local/share/jazz2`.
Not sure what's happening here but it looks like it can do `~/.local` but also needs FHS for that(?) https://github.com/deathkiller/jazz2-native/blob/13458f4f76c2c1a1ff383ec0cf835e532b269146/Sources/Jazz2/ContentResolver.cpp#L48-L51
