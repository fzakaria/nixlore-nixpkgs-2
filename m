From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Fri, 15 Sep 2023 06:19:09 +0000
Message-ID: <176694.c1720737310@nixpkgs.nixlore.dev>
In-Reply-To: <176694@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#issuecomment-1720737310
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That a rustc derivation appears in the list is to be expected. Within that derivation is should only build the std lib though.

15 Sept 2023 02:03:38 Silvan Mosberger ***@***.***>:

> 
> This doesn't appear to have fixed the linked issue, see #207435 (comment)[https://github.com/NixOS/nixpkgs/issues/207435#issuecomment-1720304196]. Ping @winterqt[https://github.com/winterqt]
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/176694#issuecomment-1720304930], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AURNSZN3Y426FJVGFY7BN3TX2OLNJANCNFSM5YCOZKQA].
> You are receiving this because you commented.
> [Tracking image][https://github.com/notifications/beacon/AURNSZOKZ7GSJ7AXGI4ANELX2OLNJA5CNFSM5YCOZKQKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOM2E4KIQ.gif]
>
