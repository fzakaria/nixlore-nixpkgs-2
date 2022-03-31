From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: fix 32-bit builds against glibc
Date: Thu, 31 Mar 2022 06:46:32 +0000
Message-ID: <166534.c1084161085@nixpkgs.nixlore.dev>
In-Reply-To: <166534@nixpkgs.nixlore.dev>
References: <166534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166534#issuecomment-1084161085
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [announcement](https://sourceware.org/pipermail/libc-alpha/2021-August/129718.html) says
> full support requires a minimum kernel version of 5.1

but that's hopefully satisfied in most of the (32-bit) cases.
