From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Fri, 29 Sep 2023 13:35:31 +0000
Message-ID: <257452.c1740909043@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1740909043
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just incorporated your patch and re-pushed, thanks. But the common lisp side will remain broken, and it looks like to resolve that we might need to update the quicklisp distro. I started updating a couple of the deps for cl-duckdb by hand and it didn't feel like the way to go.
