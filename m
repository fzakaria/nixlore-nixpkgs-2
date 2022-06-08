From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unvanquished: fix sdl event overflow
Date: Wed, 08 Jun 2022 21:07:53 +0000
Message-ID: <176319.c1150416384@nixpkgs.nixlore.dev>
In-Reply-To: <176319@nixpkgs.nixlore.dev>
References: <176319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176319#issuecomment-1150416384
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if you mean that this would block a backport of SDL, or that this would break in case SDL SDL2.0.22 would be backported (note that the future SDL2.0.24 should not have this issue)
