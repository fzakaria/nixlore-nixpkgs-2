From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: remove services.caddy.agree
Date: Mon, 26 Oct 2020 16:19:44 +0000
Message-ID: <101067.c716659548@nixpkgs.nixlore.dev>
In-Reply-To: <101067@nixpkgs.nixlore.dev>
References: <101067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101067#issuecomment-716659548
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope! It's [unconditional](https://github.com/caddyserver/caddy/blob/68529e2f9ecb6b5cb9552482d73b8337252c7f59/cmd/main.go#L46-L48) now. I believe this was introduced in [this commit](https://github.com/caddyserver/caddy/commit/b8cba62643abf849411856bd92c42b59b98779f4), although I'm not entirely certain.
