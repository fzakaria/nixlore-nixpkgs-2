From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: add check-pc-files hook to check broken pc files
Date: Sat, 17 Sep 2022 12:34:58 +0000
Message-ID: <172347.c1250063606@nixpkgs.nixlore.dev>
In-Reply-To: <172347@nixpkgs.nixlore.dev>
References: <172347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172347#issuecomment-1250063606
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I at least unblocked `glslang` by fixing those files in a1bad74390a.  The libraries are installed, so at a quick glance I can't see if they're used by another package.  Certainly feel free to improve this; overall the contents of output didn't seem very... "clean".
