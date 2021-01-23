From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Sat, 23 Jan 2021 04:58:09 +0000
Message-ID: <108063.c765867510@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-765867510
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting close to feature parity with my bash script for the single page output. I figured out how to use the AST API that libcmark provides to make simple transformations and used that to transform bracketed spans that are just ids.

It does not do admonitions yet. I think I'm much more confident that I could do things like the data definition lists too.

It compiles all the markdown in the nixpkgs manual into a single HTML page in 11 ms on my machine :speedboat:!
