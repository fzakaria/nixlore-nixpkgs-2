From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "river: refactor"
Date: Sun, 02 May 2021 17:56:01 +0000
Message-ID: <121405.c830846468@nixpkgs.nixlore.dev>
In-Reply-To: <121405@nixpkgs.nixlore.dev>
References: <121405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121405#issuecomment-830846468
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No needed for super long description about design goals copied straight from project's readmie

Here I will differ.

A `longDescription` that just repeats the short `description`, without adding substantial information to it, is not useful.

  If a long description is to be included, there is no problem in copying sentences directly from upstream README. Indeed, this is the regular practice among nixpkgs expressions, and it conveys a useful introduction about the package ("minimalist, stacked", "rivertile and riverctl" etc.).

  Also, this is not superlong at all - it ocuppies less than 15% of the file.

  Else, just remove `longDescription` completely. A mere copy-paste of the first line of upstream README that has no substantial difference compared with the short `description` is useless.
