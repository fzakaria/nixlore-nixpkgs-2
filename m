From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] firefox fails to build (seemingly after rust-1.56 update)
Date: Mon, 08 Nov 2021 14:57:32 +0000
Message-ID: <144670.c963241517@nixpkgs.nixlore.dev>
In-Reply-To: <144670@nixpkgs.nixlore.dev>
References: <144670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144670#issuecomment-963241517
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks — let's see if we get anything there.

If not, and this becomes the last blocker for a staging merge or something, I think the best way forward would be to just re-introduce Rust 1.55 and use it only for building Firefox(/Thunderbird?) until FF can build with LLVM 13.
