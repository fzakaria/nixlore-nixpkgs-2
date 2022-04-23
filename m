From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sat, 23 Apr 2022 10:19:14 +0000
Message-ID: <155851.c1107447631@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1107447631
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About SQLite, that seems to be (from Nixpkgs point of view) more of a way to generate (possibly the same) JSON, not something happenning during the evaluation, right?

We have already seen how Nixpkgs/NixOS repo split went, and I am not any more optimistic about flakes. Given that flakes RFC has been withdrawn, I think packaging _for_ Nixpkgs can be done with a «let's wait until a flakes RFC actually passes» approach.

Of course I am not saying anything about out-of-Nixpkgs repository for faster updates of Lisp packages…
