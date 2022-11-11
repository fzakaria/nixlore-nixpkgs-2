From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rml: init at 1.09.07
Date: Fri, 11 Nov 2022 11:04:26 +0000
Message-ID: <200458.c1311553657@nixpkgs.nixlore.dev>
In-Reply-To: <200458@nixpkgs.nixlore.dev>
References: <200458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200458#issuecomment-1311553657
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like manual pages are not being installed. I think we should add them; here's the relevant Makefile [part](https://github.com/reactiveml/rml/blob/master/Makefile#L38) that seems to be lost. 

Also, it would be nicer if we could split outputs to `[ "out" "lib" "doc" ]`, but that's entirely optional.
