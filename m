From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc6, gcc7, gcc8, gcc9, gcc10, gcc11: do not modify code in prePatch
Date: Mon, 10 May 2021 21:25:23 +0000
Message-ID: <121772.c837370101@nixpkgs.nixlore.dev>
In-Reply-To: <121772@nixpkgs.nixlore.dev>
References: <121772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121772#issuecomment-837370101
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I missed that.  The x86_64-darwin rebuilds would force this through staging anyway.  I'm actually surprised that gcc can cause so many rebuilds in there, with stdenv being clang-only.
