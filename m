From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: remove `-lc` from `SHLIB_LC` instead of setting `SHLIB_LC=""`
Date: Thu, 13 Jul 2023 11:08:59 +0000
Message-ID: <243230.c1634052441@nixpkgs.nixlore.dev>
In-Reply-To: <243230@nixpkgs.nixlore.dev>
References: <243230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243230#issuecomment-1634052441
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on top of #243248

@ofborg build pkgs.tests.cross.mbuffer
