From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfd: add libintl dependency for darwin.
Date: Mon, 20 Sep 2021 13:21:25 +0000
Message-ID: <138545.c922922790@nixpkgs.nixlore.dev>
In-Reply-To: <138545@nixpkgs.nixlore.dev>
References: <138545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138545#issuecomment-922922790
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So instead of this, add `libintl` into `nativeBuildInputs` unconditionally?  EDIT: oops, not `native`, it was a linker error.
