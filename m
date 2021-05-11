From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 23.3.2 -> 23.3.4
Date: Tue, 11 May 2021 10:23:36 +0000
Message-ID: <122536.c838225471@nixpkgs.nixlore.dev>
In-Reply-To: <122536@nixpkgs.nixlore.dev>
References: <122536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122536#issuecomment-838225471
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gleber Thanks for testing this!
I don't see anything in the changelog that would signify something like that.
I'm on elixir 1.11.4 and I don't have that behavior (on macos).
Perhaps your version of nixpkgs is a little old? The default 1.11 version should be 1.11.4
there has been some bug fixes brought to 1.11.2, maybe that is related?
https://github.com/elixir-lang/elixir/blob/v1.11/CHANGELOG.md
Could you update nixpkgs and try again with 1.11.4 ?
