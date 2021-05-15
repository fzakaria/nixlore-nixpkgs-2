From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 15 May 2021 07:44:07 +0000
Message-ID: <122068.c841617071@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-841617071
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see chromium regressing, probably due to the LLVM-related changes: https://hydra.nixos.org/build/142961942/nixlog/3/tail

EDIT: I'd at least hope fixing that won't need larger rebuild than chromium itself, so it might be fine to do it on master.
