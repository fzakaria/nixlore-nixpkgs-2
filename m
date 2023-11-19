From: "vtgen" <vtgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman cannot be downloaded from nixpkgs.
Date: Sun, 19 Nov 2023 03:46:41 +0000
Message-ID: <259147.c1817735630@nixpkgs.nixlore.dev>
In-Reply-To: <259147@nixpkgs.nixlore.dev>
References: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147#issuecomment-1817735630
X-GitHub-Login: vtgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for showing up late, everyone. I see a few options. It'd be nice to get some votes/opinions below so any future passersby can understand why things changed the way that they did:
> 
> 1. We do our best to maintain the `nixpkgs` version against the tip of `postman`.
> 2. We maintain a 3rd-party archive/mirror of `postman` tarballs (not super secure and also it would likely need to be the primary URL not the fallback URL since I think `fetchTree` and cousins still don't support fallback URLs.)
> 3. We remove `postman` from `nixpkgs`. This one makes me a bit sad since I'd like `nixpkgs` to support as many tools as possible, but this software _is_ non-free and there are decent alternatives to it. So, maybe it'd be good to pull support unless  `postman.com` makes a bunch of changes that makes it easier/more attractive to work with them.

Is it against "the rules" to just give people bruno when they ask for postman?  This is first I ever heard of bruno, even briefly looking for alternatives cus postman is now :-1: , I didn't come across it.  If i had tried to install postman or postman-free or something like that and got bruno it would have scratched my itch :shrug:. (I just came across this thread once again trying trying to get postman up; and now I have bruno and doubt I will ever use postman again. ) 

bruno is now packaged in unstable.

  `nix-shell -p bruno`

I would recommend to the maintainers they put something like 'postman alternative' in the description so people searching for postman will find bruno.
