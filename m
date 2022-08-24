From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add toIntBase function to parse hex and octal integer strings
Date: Wed, 24 Aug 2022 00:05:10 +0000
Message-ID: <187945.c1225008270@nixpkgs.nixlore.dev>
In-Reply-To: <187945@nixpkgs.nixlore.dev>
References: <187945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187945#issuecomment-1225008270
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some open questions:
- Should this be a builtin and done in C++ instead?
- Is there a better way to do the alphabet thing? Maybe it should be generated with a function instead.
- Where should the base max out? 16, 32?
- Should this replace the existing `parseJSON` implementations of `toInt` and `toIntBase10`?
