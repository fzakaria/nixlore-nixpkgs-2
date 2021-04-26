From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dtoa: disable hardening feature based on more accurate condition
Date: Mon, 26 Apr 2021 19:22:34 +0000
Message-ID: <120714.c827085133@nixpkgs.nixlore.dev>
In-Reply-To: <120714@nixpkgs.nixlore.dev>
References: <120714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120714#issuecomment-827085133
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to trigger this outside of Darwin for this particular package but I did in kitty, see here: https://github.com/NixOS/nixpkgs/pull/99577/commits/11deddb7c801bbfa89e1e2695194454a36740fb2.
But even if it's not possible to trigger this on Linux yet because of the build failure with Clang, this is still a step in the right direction and also doesn't break anything.
