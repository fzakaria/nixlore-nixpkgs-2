From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sun, 24 Apr 2022 14:52:22 +0000
Message-ID: <155851.c1107856913@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1107856913
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Does anyone know if it's possible to pre-configure ASDF to load some system from a different file than
> `(concatenate 'string system-name ".asd")`? I'm reading the docs but can't find anything.

I would assume that for that level of nuance you need to read the source and the comments.

(The comments are pretty extensive for complicated parts…)

My silly guess would be: would just load-asd on the already known file be good enough?

Of course, if there is a conflicting .asd inside the search path, we might end up with a surprise in some situations…
