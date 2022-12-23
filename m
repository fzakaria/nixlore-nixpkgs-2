From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-beta: 5.0-17269 -> 5.0-17995
Date: Fri, 23 Dec 2022 10:30:20 +0000
Message-ID: <207394.c1363827390@nixpkgs.nixlore.dev>
In-Reply-To: <207394@nixpkgs.nixlore.dev>
References: <207394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207394#issuecomment-1363827390
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say that this should not be merged:
- Dolphin switched from Qt5 to Qt6. The reason this compiles is that Dolphin vendors many of its dependencies, including Qt. (This is obviously fixable with a manual PR)
- The switch to Qt6 introduced upstream a big regression: https://bugs.dolphin-emu.org/issues/12913. I'd wait until it's fixed before updating.
