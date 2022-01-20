From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Thu, 20 Jan 2022 11:50:31 +0000
Message-ID: <155851.c1017419271@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1017419271
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm I understand, that is problematic

interaction between the imported and manual packages is kind of tricky

Maybe I could load the quicklisp packages without rewriting their dependency trees at first, then load the manual packages and provide quicklisp imports as additional libraries. Just to break the current inter-dependency. Then go through the resulting thing and do whatever such as prefer manual libs to ql. Then build that derivation
