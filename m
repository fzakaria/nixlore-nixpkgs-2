From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: rename & expose builders
Date: Thu, 27 Apr 2023 16:05:44 +0000
Message-ID: <228467.c1525961954@nixpkgs.nixlore.dev>
In-Reply-To: <228467@nixpkgs.nixlore.dev>
References: <228467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228467#issuecomment-1525961954
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not even sure we need two functions. What do you think?
EDIT: changed my mind.

What about `mkFlutter` for the one with `dartHash` and `dartVersion` and mkCustomFlutter for the more general one?
Or just not exposing the first here altogether, since it is only used here.
