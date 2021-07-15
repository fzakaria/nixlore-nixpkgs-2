From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.05] docker: 20.10.2 -> 20.10.6
Date: Thu, 15 Jul 2021 21:46:08 +0000
Message-ID: <130289.c881033293@nixpkgs.nixlore.dev>
In-Reply-To: <130289@nixpkgs.nixlore.dev>
References: <130289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130289#issuecomment-881033293
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #128354. We should backport 20.10.7 afterwards to address CVE-2021-30465. The runc version is already present in this derivation, but docker was only supposed to switch as of 20.10.7.
