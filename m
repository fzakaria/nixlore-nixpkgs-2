From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrok: 1.3.4 -> 1.4.0
Date: Wed, 20 Sep 2023 20:44:41 +0000
Message-ID: <250809.c1728401049@nixpkgs.nixlore.dev>
In-Reply-To: <250809@nixpkgs.nixlore.dev>
References: <250809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250809#issuecomment-1728401049
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> while other packages also do that for similar reasons

And all of them shouldn't. We have to say no to new packages doing it at some point.



> I am not sure how i should use `nodePackages` for this?

You can refer to a vendored `package.json` from `node-packages.json`.
