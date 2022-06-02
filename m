From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: add escapeSystemdArgs
Date: Thu, 02 Jun 2022 17:56:04 +0000
Message-ID: <175907.c1145151473@nixpkgs.nixlore.dev>
In-Reply-To: <175907@nixpkgs.nixlore.dev>
References: <175907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175907#issuecomment-1145151473
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks like it's a small subset of the functionality provided by `lib.escapeSystemdExecArg{,s}`. in general it's also preferrable for the *modules* to handle escaping of argument rather than forcing it into the user where possible.
