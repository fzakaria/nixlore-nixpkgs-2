From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: add escapeSystemdArgs
Date: Thu, 02 Jun 2022 18:03:07 +0000
Message-ID: <175907.c1145157921@nixpkgs.nixlore.dev>
In-Reply-To: <175907@nixpkgs.nixlore.dev>
References: <175907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175907#issuecomment-1145157921
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this looks like it's a small subset of the functionality provided by `lib.escapeSystemdExecArg{,s}`.

Oh wow, I completely missed those;  they live under `util` not `lib`, though.

> in general it's also preferrable for the _modules_ to handle escaping of argument rather than forcing it into the user where possible.

I don't understand.

This diff just adds the libraries.
Once they'd be in, modules could start using them.

Anyways, given that `util.escapeSystemdExecArg` already exists I have no intention of duplicating this.

Thanks!
