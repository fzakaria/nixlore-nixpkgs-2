From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reason: fix build with OCaml < 4.07
Date: Wed, 03 Aug 2022 17:20:03 +0000
Message-ID: <184985.c1204254790@nixpkgs.nixlore.dev>
In-Reply-To: <184985@nixpkgs.nixlore.dev>
References: <184985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184985#issuecomment-1204254790
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #184390 has been merged without review

Untrue. I have reviewed it. Do you mean my review does not count?

Notice: Reason has tests. Tests passed. This problem did not show in `nixpkgs-review`. Which I did [run](https://github.com/NixOS/nixpkgs/pull/184390#issuecomment-1202490314). And yes, I did not test some ancient version in an *ad-hoc* manner.

> so `reason` (similarly to all dependent packages) is currently broken for OCaml versions below 4.07.

Thanks for pointing out. I don't mind correcting any problem as long as I am aware of it.

I think the underlying issue here is the method of testing older versions of OCaml.

Still, if you think my contributions are unhelpful, being of low quality, I'd prefer to stop contributing instead of creating problems (which are far too many already). Just let me know. (I am fine either way.)
