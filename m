From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases.nix: convert or remove aliases older than 2019-06-01
Date: Mon, 21 Feb 2022 07:54:01 +0000
Message-ID: <161146.c1046567809@nixpkgs.nixlore.dev>
In-Reply-To: <161146@nixpkgs.nixlore.dev>
References: <161146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161146#issuecomment-1046567809
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the `ocaml-ng` parts are old, but they seem to be removed directly, without passing through the `throw` phase. And I can't see why; it doesn't match the commit description.

Forgot to turn them into throws, I'll convert them later but I'm not sure how to

If you know then feel free to push directly to the pr branch
