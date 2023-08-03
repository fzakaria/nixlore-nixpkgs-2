From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: init at 1.4.0
Date: Thu, 03 Aug 2023 16:06:45 +0000
Message-ID: <246975.c1664255428@nixpkgs.nixlore.dev>
In-Reply-To: <246975@nixpkgs.nixlore.dev>
References: <246975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246975#issuecomment-1664255428
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently stuck at build not picking up `guile-git` for some reason.

Probably because `guile` defaults to `guile_2_2` in nixpkgs? Maybe an override would help?

EDIT: `guile` now defaults to `guile_3_0`, see #247013.
