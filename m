From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebkit: fix build with bison-3.7
Date: Thu, 29 Oct 2020 14:33:33 +0000
Message-ID: <96309.c718793424@nixpkgs.nixlore.dev>
In-Reply-To: <96309@nixpkgs.nixlore.dev>
References: <96309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96309#issuecomment-718793424
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fix could be applied to 5.15 too.

it will [un-break qtwebkit](https://github.com/NixOS/nixpkgs/blob/edb26126d98bc696f4f3e206583faa65d3d6e818/pkgs/development/libraries/qt-5/modules/qtwebkit.nix#L75) and, consequently, [qt5.full](https://github.com/NixOS/nixpkgs/blob/edb26126d98bc696f4f3e206583faa65d3d6e818/pkgs/development/libraries/qt-5/5.15/default.nix#L155).
