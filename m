From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nixos-rebuild` when cross building flakes
Date: Thu, 31 Mar 2022 15:43:08 +0000
Message-ID: <166502.r927807933@nixpkgs.nixlore.dev>
In-Reply-To: <166502@nixpkgs.nixlore.dev>
References: <166502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166502#pullrequestreview-927807933
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this and it works as expected (even in the case of rebuild failure). One minor thing is to replace nested `if` with `&&`, as suggested below.
