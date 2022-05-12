From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.1.1 -> 1.1.2
Date: Thu, 12 May 2022 12:47:55 +0000
Message-ID: <172625.c1124951683@nixpkgs.nixlore.dev>
In-Reply-To: <172625@nixpkgs.nixlore.dev>
References: <172625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172625#issuecomment-1124951683
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A bug was found in runc where runc exec --cap executed processes with
non-empty inheritable Linux process capabilities, creating an atypical Linux
environment. For more information, see [GHSA-f3fp-gc8g-vw66](https://github.com/opencontainers/runc/security/advisories/GHSA-f3fp-gc8g-vw66) and
CVE-2022-29162.

https://github.com/opencontainers/runc/security/advisories/GHSA-f3fp-gc8g-vw66

All versions before 1.2.1 are vulnerable and release-21.11 has 1.0.3, can someone here look into backporting the fix?
