From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bupstash, httm, rustpython: unbreak on x86_64-darwin
Date: Fri, 06 Jan 2023 22:01:16 +0000
Message-ID: <209065.c1374184632@nixpkgs.nixlore.dev>
In-Reply-To: <209065@nixpkgs.nixlore.dev>
References: <209065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209065#issuecomment-1374184632
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the length falls between `#define ARG_MAX (256 * 1024)` on macOS 10.15 and `#define ARG_MAX (1024 * 1024)` on macOS 11+, and it seems like `ARG_MAX` [can't be changed](https://stackoverflow.com/questions/48014798/raise-command-line-argument-string-size-limit-arg-max-mac-osx). What a pity.

And also, linking to the meta issue at #41340.
