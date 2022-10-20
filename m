From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Thu, 20 Oct 2022 16:40:27 +0000
Message-ID: <155851.c1285854780@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1285854780
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> E.g. `cl-async-util` and `cl-async-base`, which are basically local to `cl-async`, are both exposed alongside it. Do you know why this is?

I made systems exist in their own `.asd` file to ensure that there is always a single `<package>.asd` file in the asdf source registry. otherwise it's ambiguous from which one to load <package>.

I think that asdf started warning about this some time ago, which caused a huge drama
