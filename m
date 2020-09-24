From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dot-merlin-reader: init at 3.4.0
Date: Thu, 24 Sep 2020 16:12:09 +0000
Message-ID: <98603.c698443125@nixpkgs.nixlore.dev>
In-Reply-To: <98603@nixpkgs.nixlore.dev>
References: <98603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98603#issuecomment-698443125
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fear that the opam description does not tell you about this kind of constraints.

The `dot-merlin-reader` has at least one more responsibility: communicate (what has been read in the `.merlin` files) to `merlin`. It might be the case that the communication protocol rely on OCaml built-in serialization (aka marshaling) — which would be unfortunate…
