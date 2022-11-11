From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Fri, 11 Nov 2022 11:04:43 +0000
Message-ID: <155851.c1311553960@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1311553960
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I think about the slashy systems problem, if there is a way to `asdf:load-system` *without* compiling the `.lisp` files, that would maybe solve it? Do you know of such a way?

To me it seems that asdf is simply hard-coded to compile every `.lisp` file, unfortunately.
