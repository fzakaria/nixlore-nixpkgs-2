From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.pkgsStatic.bash
Date: Mon, 01 Apr 2024 15:23:03 +0000
Message-ID: <210251.c2029947306@nixpkgs.nixlore.dev>
In-Reply-To: <210251@nixpkgs.nixlore.dev>
References: <210251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210251#issuecomment-2029947306
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsStatic and pkgsMusl don't compose well. `pkgsMusl.bash` works, `pkgsStatic.bash` works (the latter is using musl, too).

The other direction (`pkgsStatic.pkgsMusl`) is also broken, see #136549.
