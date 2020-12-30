From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cling is packaged in a way that makes it slightly inconvenient to work with an external clang
Date: Wed, 30 Dec 2020 20:25:26 +0000
Message-ID: <107970.c752747546@nixpkgs.nixlore.dev>
In-Reply-To: <107970@nixpkgs.nixlore.dev>
References: <107970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107970#issuecomment-752747546
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless my toes are tripping over each other again, `/nix/store/5maaxj22nspy8nm4c19sxjmwy8pyijgq-cling-unwrapped-0.7/include` contains both a clang and a cling directory, both of which need to be searched for headers. This is what I would like to be split. I'm not sure whats in the other clang include dir, but that's a third thing. I think I'm asking for splitting/minimizing https://github.com/codedownio/nixpkgs/blob/8c36b50a23bd4cd806e573c248361b3340d89781/pkgs/development/interpreters/cling/default.nix#L77 .
