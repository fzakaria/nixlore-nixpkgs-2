From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't recompile xmonad.
Date: Wed, 25 Aug 2021 07:50:14 +0000
Message-ID: <133455.c905268072@nixpkgs.nixlore.dev>
In-Reply-To: <133455@nixpkgs.nixlore.dev>
References: <133455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133455#issuecomment-905268072
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I think of it, we should probably make  `environment.systemPackages` complain loudly if you put a haskell library there. Maybe point people to `ghcWithPackages` as well..
