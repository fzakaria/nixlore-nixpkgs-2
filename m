From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 1.0.0 -> 0.24.0
Date: Sat, 06 Feb 2021 18:56:34 +0000
Message-ID: <112162.c774524558@nixpkgs.nixlore.dev>
In-Reply-To: <112162@nixpkgs.nixlore.dev>
References: <112162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112162#issuecomment-774524558
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Rust programs using sequoia will bring in their own copy, rather than using this package, I think this package is only really useful for the command line tool. So we should probably use the version of the CLI, rather than the library.
