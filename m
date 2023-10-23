From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [Backport release-23.05] quartus-prime-lite: improvements & fixes
Date: Mon, 23 Oct 2023 15:39:10 +0000
Message-ID: <260906.c1775482806@nixpkgs.nixlore.dev>
In-Reply-To: <260906@nixpkgs.nixlore.dev>
References: <260906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260906#issuecomment-1775482806
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ugh, there's a runtime error that makes the GUI blank / all white. It happens only in this backport PR (not nixpkgs-unstable), starting with the quartus-prime-lite: buildFHSEnvChroot -> buildFHSEnv commit.

Fixed with the latest commit (`quartus-prime-lite: workaround buildFHSEnv regression on release-23.05`).
