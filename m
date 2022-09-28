From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Wed, 28 Sep 2022 07:50:49 +0000
Message-ID: <191724.r1123189023@nixpkgs.nixlore.dev>
In-Reply-To: <191724@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#pullrequestreview-1123189023
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds OK, but I haven't tested anything.

Nit suggestions:
- `-F` for grep to get more precision of matching (and perhaps faster)
- `-q` for grep instead of redirection, maybe?

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
