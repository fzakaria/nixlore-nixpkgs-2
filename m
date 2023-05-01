From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ppp: 2.4.9 -> 2.5.0
Date: Mon, 01 May 2023 15:34:09 +0000
Message-ID: <217132.c1529842523@nixpkgs.nixlore.dev>
In-Reply-To: <217132@nixpkgs.nixlore.dev>
References: <217132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217132#issuecomment-1529842523
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This networkmanager-sstp patch doesn't apply as is
```
applying patch /nix/store/62i0kriwyqaa2z2pq7sg7hnaads379ns-support-ppp-2.5.0.patch
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/src/nm-sstp-pppd-compat.h
|+++ b/src/nm-sstp-pppd-compat.h
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
2 out of 2 hunks ignored
patching file src/nm-sstp-pppd-plugin.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file src/nm-sstp-pppd-plugin.c.rej
```
