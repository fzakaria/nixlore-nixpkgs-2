From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: Add lib/static outputs, remove reference to gcc
Date: Fri, 18 Feb 2022 10:11:31 +0000
Message-ID: <131868.c1044271304@nixpkgs.nixlore.dev>
In-Reply-To: <131868@nixpkgs.nixlore.dev>
References: <131868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131868#issuecomment-1044271304
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C(++) asserts can do such issues; I remember e.g. in boost.  Similar macros include `__FILE__` in the message to indicate error location, and it may be an absolute path (or not, based on how compiler gets called IIRC).
