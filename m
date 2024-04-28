From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Sun, 28 Apr 2024 11:17:44 +0000
Message-ID: <208242.c2081439010@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2081439010
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you like to have a "code action" based on AST, instead of having pattern matching stuff?

A parser-based approach would be incredibly useful, if only because it would eliminate many potential false positives.  As I commented [on the documentation issue](https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2081437395):
> I think it's still fine (and quite ergonomic) to use with... outside of implicitly recursive attrsets, which have other issues anyways when it comes to derivations, like overrides not behaving as one could hope.
>
> From that point of view, wouldn't it make more sense to deprecate the mkDerivation rec { ... } antipattern instead?
