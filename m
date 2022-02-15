From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Tue, 15 Feb 2022 21:52:33 +0000
Message-ID: <156808.c1040832390@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1040832390
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to be able to switch out packages without rebuilding its reverse dependencies (like upstream wants you to be able to) then you should use something other than Nix.

I don't feel like this is a practical solution to any user's problems. I feel as though the message here has devolved a bit into "no, not that way" without offering an alternative solution that actually meets our needs. As maintainers (and users!) of the JAX ecosystem, @ndl and I have found a solution that works very very well for us. I'm open to entertaining alternative designs to meet our specific needs, but we need concrete ideas not just "don't do it".
