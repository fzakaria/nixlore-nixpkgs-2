From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: don't depend on OpenGL on darwin
Date: Fri, 31 Dec 2021 21:52:56 +0000
Message-ID: <152993.c1003456204@nixpkgs.nixlore.dev>
In-Reply-To: <152993@nixpkgs.nixlore.dev>
References: <152993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152993#issuecomment-1003456204
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenGL is probably only useful for providing "tiffgt", but we don't provide it on Linux, and, I doubt, that it will be missed on darwin.
