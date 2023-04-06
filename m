From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: set QT_QPA_PLATFORM=xcb
Date: Thu, 06 Apr 2023 14:23:04 +0000
Message-ID: <224969.c1499148283@nixpkgs.nixlore.dev>
In-Reply-To: <224969@nixpkgs.nixlore.dev>
References: <224969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224969#issuecomment-1499148283
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But that results in a very slow build, as FreeCAD is being compiled instead of being fetched from cache.nixos.org

This is not exactly a good argument when we are talking about a source-based distro.

My question is if there is any difference between setting or not setting this option. On the worst hypothesis we can add a guard option `steQtQpaPlatformAsXCB` (sorry no good ideas for names now).
