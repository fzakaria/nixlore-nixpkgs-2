From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use -fwrapv instead of -fno-strict-overflow in clang
Date: Sat, 15 Jul 2023 06:55:02 +0000
Message-ID: <243595.c1636691608@nixpkgs.nixlore.dev>
In-Reply-To: <243595@nixpkgs.nixlore.dev>
References: <243595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243595#issuecomment-1636691608
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't even work as-is because @isClang@ is not always being substituted properly. I'll leave it as-is pending initial feedback.
