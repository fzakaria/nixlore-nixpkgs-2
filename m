From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.12.1 -> 1.12.2
Date: Mon, 12 Jul 2021 03:16:44 +0000
Message-ID: <129094.c877938267@nixpkgs.nixlore.dev>
In-Reply-To: <129094@nixpkgs.nixlore.dev>
References: <129094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129094#issuecomment-877938267
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for this!
@ydlr remember when we where trying to integrate mix2nix and we where doing dependency loading? We figured we could just use ERL_LIBS and simplify the code. It looks like that is out of the question now.
If that is the problem, the fix should be a little painful but possible.
Let's keep this open for now.
