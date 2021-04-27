From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pull request template: cleanup
Date: Tue, 27 Apr 2021 03:09:35 +0000
Message-ID: <117537.c827281404@nixpkgs.nixlore.dev>
In-Reply-To: <117537@nixpkgs.nixlore.dev>
References: <117537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117537#issuecomment-827281404
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adds all the VM tests to the relevant packages as passthru.tests

I've had a similar idea in my todo list for a while too.

Maybe we could also add a `meta.documentation` field in a similar vein.

> I'm hoping to keep pruning this list down, maybe by making a tool that just automates these tasks listed there and having a single case be “run $tool”

That sounds a lot like nixpkgs-review to me.

See also https://github.com/Mic92/nixpkgs-review/issues/77
