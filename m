From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [Backport release-23.05] quartus-prime-lite: improvements & fixes
Date: Sun, 22 Oct 2023 11:40:39 +0000
Message-ID: <260906.c1774070797@nixpkgs.nixlore.dev>
In-Reply-To: <260906@nixpkgs.nixlore.dev>
References: <260906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260906#issuecomment-1774070797
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ugh, there's a runtime error that makes the GUI blank / all white. It happens only in this backport PR (not nixpkgs-unstable), starting with the `quartus-prime-lite: buildFHSEnvChroot -> buildFHSEnv` commit.

Commit c945723356c17f0570217dedefac645721d6fb70 needs backporting.
