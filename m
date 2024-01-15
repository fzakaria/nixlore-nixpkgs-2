From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 17:30:54 +0000
Message-ID: <133542.c1892560218@nixpkgs.nixlore.dev>
In-Reply-To: <133542@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#issuecomment-1892560218
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we use `mkDefault` for all DEs, rather than somewhat arbitrarily deciding that some of them don't need it?

Not opposed to that. My thought there was that for some DEs like Gnome the users' choice is pretty unambiguous while for others like sway the user could conceivably want something else than our default.
