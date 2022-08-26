From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] linux: disable NTFS_FS, enable NTFS3_LZX_XPRESS and NTFS3_FS_POSIX_ACL
Date: Fri, 26 Aug 2022 19:55:54 +0000
Message-ID: <185839.c1228877665@nixpkgs.nixlore.dev>
In-Reply-To: <185839@nixpkgs.nixlore.dev>
References: <185839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185839#issuecomment-1228877665
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't rebase on top of master, especially for no good reason. Staging is usually a bit behind master.

You just pinged a bunch of unrelated people and caused a merge conflict.

Do a fetch and then subset rebase 014f12b87e86de306fcb04f184ba933a64e4596e on top of current staging (not master). Alternatively, hard reset to staging and cherry-pick 014f12b87e86de306fcb04f184ba933a64e4596e.
