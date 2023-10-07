From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib: fix udev rules
Date: Sat, 07 Oct 2023 08:38:36 +0000
Message-ID: <258667.c1751652349@nixpkgs.nixlore.dev>
In-Reply-To: <258667@nixpkgs.nixlore.dev>
References: <258667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258667#issuecomment-1751652349
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `indilib` now fails on ofborg for aarch64-darwin, but used to compile on it. I'm not sure what caused the issue since most changes are conditional for `stdenv.isLinux`. Maybe the modified `cmakeFlags` are a problem.
