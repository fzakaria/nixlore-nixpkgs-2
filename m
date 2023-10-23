From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: component packages for `bootstrap-tools`
Date: Mon, 23 Oct 2023 22:01:58 +0000
Message-ID: <260193.c1776091321@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193#issuecomment-1776091321
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Congratulations on getting near the finish line!

Maybe an English nitpick, but is there a proof somewhere that no lesser bootstrap is possible?  That's what *minimal* means (an element of a partial order such that any other element less-than-or-equal-to it is equal to it).

- https://en.wikipedia.org/wiki/Minimal_element

I think you might have meant *minimalist* or *minimized* or something else.

I didn't bring this up earlier since until now there appeared to be more pressing problems, but it looks like those have all been conquered!

I only point it out because, although this is quite an achievement, the entire `nix` binary and all the libraries it links are still part of the not-source-code bootstrap input.  The name of this project seems to imply that isn't possible, but in fact guix has already shown that it is.

If we were to someday have a bootstrap starting from only a scheme/forth interpreter written in hex0, would that be `less-than-minimal-bootstrap`?
