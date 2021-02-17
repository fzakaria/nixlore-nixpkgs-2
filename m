From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: 1.21.3.4021-5a0a3e4b2 -> 1.21.3.4046-3c1c83ba4
Date: Wed, 17 Feb 2021 21:20:01 +0000
Message-ID: <113480.c780861536@nixpkgs.nixlore.dev>
In-Reply-To: <113480@nixpkgs.nixlore.dev>
References: <113480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113480#issuecomment-780861536
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> Ah right, for overrides it would make things more consistent. Alltho I don't see much of a usecase for that here since it's an unfree package.

While I do agree on the last part, I think it would be a good idea to just add them:
- more consistent to other packages
- it doesn't have a disadvantage (correct me if I'm wrong)
- nixpkgs-review won't throw a suggestion anymore
- it being best practice

I don't know how adding it would work in terms of "best practices":
Adding 2 lines is pretty easy.
- Is this something to do in it's own commit / pull request?
- Is this something to just add with the next version bumb? They are pretty frequent & I'm trying to keep track of them.
- Is this something you would first create a issue for, discussing if it's even wanted?
