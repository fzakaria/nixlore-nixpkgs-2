From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 16 Aug 2020 23:19:49 +0000
Message-ID: <92708.c674591005@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-674591005
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm looks like that was only the first darwin problem. The main problem is that the unbundling patch fixes `Makefile.gnu` but doesn't make equivalent changes to `Makefile.osx`.
