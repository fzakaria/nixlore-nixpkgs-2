From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lapce segfaults when opening a file or folder
Date: Tue, 20 Sep 2022 12:33:00 +0000
Message-ID: <191563.c1252288302@nixpkgs.nixlore.dev>
In-Reply-To: <191563@nixpkgs.nixlore.dev>
References: <191563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191563#issuecomment-1252288302
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eliot00 hello sorry for disturbing you, have you ever countered this error message before? It seems one of the dependencies is throwing an error because it wants to read an unexisting file?

This is the log btw https://gist.github.com/tengkuizdihar/b63833597d922d17ceb2325f14a07ae6

I've tried adding tree-sitter to the buildInputs and it still doesn't work. I don't know how to "inject" tree-sitter-markdown so it's discoverable by the [build.rs in this repository](https://github.com/dzhou121/tree-sitter-markdown/blob/split_parser/bindings/rust/build.rs).
