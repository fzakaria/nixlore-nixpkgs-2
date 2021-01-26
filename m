From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test whether all agda packages build on CI
Date: Tue, 26 Jan 2021 13:18:34 +0000
Message-ID: <98209.c767535317@nixpkgs.nixlore.dev>
In-Reply-To: <98209@nixpkgs.nixlore.dev>
References: <98209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98209#issuecomment-767535317
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alexarice @neosimsim Do you think it makes sense to simply define a derivation `agdaWithAllPackages` and add that as a top-level package? Or as an attribute inside the agda namespace, and then we can build it manually when reviewing?

Would that even be possible if packages have colliding modules? Should be right, since every package is built with its own `agda.withPackages`?
