From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia: 0.16.0 -> 0.17.0
Date: Tue, 16 Jun 2020 13:59:58 +0000
Message-ID: <90591.c644784691@nixpkgs.nixlore.dev>
In-Reply-To: <90591@nixpkgs.nixlore.dev>
References: <90591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90591#issuecomment-644784691
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's unfortunate :-/

One thing we can try though, is to reduce the number of tests run in parallel by overriding the check phase, and setting the `--jobs` option in `cargo test`.
