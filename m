From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv4: can't enable dnn_superres even enabling all flags
Date: Mon, 10 Jul 2023 18:16:35 +0000
Message-ID: <242561.c1629469309@nixpkgs.nixlore.dev>
In-Reply-To: <242561@nixpkgs.nixlore.dev>
References: <242561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242561#issuecomment-1629469309
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the problem. That's a old branch and I am working on backporting stuff to there.

My NixOS branch detects fine but I need to enable the feature flags.

Edit: actually the problem was not the branch but the default shell was referencing vanilla opencv3 so I had to disable direnv to isolate the problem. Actually everything works fine. Sorry to bother.
