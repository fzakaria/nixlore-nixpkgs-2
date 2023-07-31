From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] hedgedoc: apply patch for CVE-2023-38487
Date: Mon, 31 Jul 2023 00:55:11 +0000
Message-ID: <246274.c1657338655@nixpkgs.nixlore.dev>
In-Reply-To: <246274@nixpkgs.nixlore.dev>
References: <246274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246274#issuecomment-1657338655
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically these are patch/fix releases, but the content of those releases - removing support for certain nodejs and yarn versions, and changes to the user interface - is barely a patch/fix release kind of change.
The diff from 1.9.7 to 1.9.9 is 51 changed files with 18,774 additions and 12,560 deletions.
This is why I would say the risk of breaking stuff is quite high, and we should only backport important bug/security fixes on top of 1.9.7 for NixOS 23.05.
