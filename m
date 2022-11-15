From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Tue, 15 Nov 2022 10:42:01 +0000
Message-ID: <155851.c1315124079@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1315124079
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the most proper solution available would be just to provide ASDF a function for compiled output location that tries next to the source file, in the current build output, and in $HOME-stored cache in that order…
