From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_14: init at 1.14.0
Date: Mon, 05 Sep 2022 20:56:42 +0000
Message-ID: <189355.c1237452836@nixpkgs.nixlore.dev>
In-Reply-To: <189355@nixpkgs.nixlore.dev>
References: <189355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189355#issuecomment-1237452836
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice to see you around here @shanesveller (I enjoyed quite enjoyed your blog when I was doing elixir)! Thank you for the contribution!

I think this is fine to merge to make the update available to everyone.

Regarding the UTF8 problem, I've never found how to fix it with nix as well. We are doing exactly what you pointed @cw789 but it seems it's not enough.
However I don't think the compilation error is a UTF8 problem here, it looks like the dependency is using an old alias for a function (defdelegate) and it should be a matter of updating the dependency. Hopefully the maintainer answers and we update the main elixir version in nixpkgs.

(let me know of course if you disagree).
