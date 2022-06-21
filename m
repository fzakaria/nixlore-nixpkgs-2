From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: unbreak on darwin using VTK_VERSIONED_INSTALL
Date: Tue, 21 Jun 2022 15:16:29 +0000
Message-ID: <178291.c1161902651@nixpkgs.nixlore.dev>
In-Reply-To: <178291@nixpkgs.nixlore.dev>
References: <178291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178291#issuecomment-1161902651
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems it does indeed break rtabmap:

Does it not use `${VTK_LIBRARY_DIRS}`? If not, then it's a bug there.
https://cmake.org/cmake/help/v3.0/module/FindVTK.html
