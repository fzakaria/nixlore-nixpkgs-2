From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlboot: init unstable-2021-09-08
Date: Thu, 07 Oct 2021 21:50:03 +0000
Message-ID: <140900.c938180842@nixpkgs.nixlore.dev>
In-Reply-To: <140900@nixpkgs.nixlore.dev>
References: <140900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140900#issuecomment-938180842
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is cool, but I would prefer if the bootstrapping was done in Nixpkgs and not the package -- packages doing their own bootstrapping generally causes issues long term. Would it be possible to package the `miniml` compiler and OCaml interpreter separately? And if so, then use those packages (so those tools pre-built) to do the OCaml build? OK if the handwritten lexer isn't packaged separately --- I'm OK with that being more one-off.
