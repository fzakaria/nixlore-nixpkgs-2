From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] firefox fails to build (seemingly after rust-1.56 update)
Date: Sun, 07 Nov 2021 20:29:17 +0000
Message-ID: <144670.c962675706@nixpkgs.nixlore.dev>
In-Reply-To: <144670@nixpkgs.nixlore.dev>
References: <144670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144670#issuecomment-962675706
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be very nervous about it — Rust tends to depend pretty tightly on a specific LLVM version, aiui.  I'd be more confident in things working if we just downgraded Rust, but the current release is in the unusual situation of having just had a high-profile security patch, which wasn't backported to any older versions.

Has this been reported upstream?  Is there maybe a Firefox patch they could use?  Presumably it won't just be us having this problem.
