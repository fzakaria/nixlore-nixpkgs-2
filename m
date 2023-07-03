From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencolorio-2.2.0.drv, prevents blender-3.5.1.drv and system-path.drv from building
Date: Mon, 03 Jul 2023 11:21:45 +0000
Message-ID: <241125.c1617996162@nixpkgs.nixlore.dev>
In-Reply-To: <241125@nixpkgs.nixlore.dev>
References: <241125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241125#issuecomment-1617996162
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect has identified https://github.com/NixOS/nixpkgs/pull/238978 (specifically 0fe7fee623de691acff1db0178de01e39a22319d) as the source of this failure in nixpkgs, cc @fpletz. See also upstream issue https://github.com/AcademySoftwareFoundation/OpenColorIO/issues/1800.
