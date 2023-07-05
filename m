From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: fix huge closure size by removing PostScript docs
Date: Wed, 05 Jul 2023 13:48:25 +0000
Message-ID: <241686.c1621799162@nixpkgs.nixlore.dev>
In-Reply-To: <241686@nixpkgs.nixlore.dev>
References: <241686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241686#issuecomment-1621799162
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, added `lib.optionalString docSupport`, removed `-f`, added a comment.
