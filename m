From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: drop removed dell option
Date: Mon, 09 Oct 2023 19:31:08 +0000
Message-ID: <260048.c1753586475@nixpkgs.nixlore.dev>
In-Reply-To: <260048@nixpkgs.nixlore.dev>
References: <260048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260048#issuecomment-1753586475
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified it fixes the build and it seems safe enough.

However I suspect that more related cleanups could be done later, e.g. probably removal of the smbios dependency, at a glance from https://github.com/fwupd/fwupd/commit/c01f7adfb3db56bcbe517eda8820c20480d1f2f1
