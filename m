From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: disable trampoline generation when installing packages
Date: Wed, 17 Feb 2021 16:40:37 +0000
Message-ID: <109370.c780687334@nixpkgs.nixlore.dev>
In-Reply-To: <109370@nixpkgs.nixlore.dev>
References: <109370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109370#issuecomment-780687334
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collares I've tried it both ways several times in trying to debug things. It is disabled at this moment, but I ran with it enabled yesterday. I'm happy to try variations!

I admit I don't really understand its exact impact, so whenever I notice an issue I try it both ways with a few emacs restarts each way, and keep an eye on whether or not there's an Async compilation buffer and what it's doing.
