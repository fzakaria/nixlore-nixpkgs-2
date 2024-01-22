From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-23 -> 2.38-27
Date: Mon, 22 Jan 2024 20:47:20 +0000
Message-ID: <258972.rc1462397493@nixpkgs.nixlore.dev>
In-Reply-To: <258972.rc1454962456@nixpkgs.nixlore.dev>
References: <258972@nixpkgs.nixlore.dev> <258972.rc1454962456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258972#discussion_r1462397493
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/2.38-master.patch.gz b/pkgs/development/libraries/glibc/2.38-master.patch.gz

Those artifacts should then either be generated from text-based formats or be fetched from somewhere else.

Binaries in Git are *incredibly* inefficient in both size and, more importantly, performance and Nixpkgs can already be a challenge in those regards.
