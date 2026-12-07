From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage: use python-build instead of pip in build phase
Date: Mon, 07 Dec 2026 19:12:39 +0000
Message-ID: <90132.c7493266567@nixpkgs.nixlore.dev>
In-Reply-To: <90132@nixpkgs.nixlore.dev>
References: <90132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90132#issuecomment-7493266567
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done in 6c85fff30261 ("python3.pkgs.buildPythonPackage: switch to PyPA build and installer"): `buildPythonPackage` now builds with `pypaBuildHook`.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
