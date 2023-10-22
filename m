From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [Backport release-23.05] quartus-prime-lite: improvements & fixes
Date: Sun, 22 Oct 2023 10:50:26 +0000
Message-ID: <260906.r1691412043@nixpkgs.nixlore.dev>
In-Reply-To: <260906@nixpkgs.nixlore.dev>
References: <260906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260906#pullrequestreview-1691412043
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ugh, there's a runtime error that makes the GUI blank / all white. It happens only in this backport PR (not nixpkgs-unstable), starting with the `quartus-prime-lite: buildFHSEnvChroot -> buildFHSEnv` commit.
