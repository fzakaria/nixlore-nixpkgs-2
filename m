From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: Use sudo or doas based on configuration
Date: Tue, 22 Nov 2022 19:53:25 +0000
Message-ID: <191974.c1324170183@nixpkgs.nixlore.dev>
In-Reply-To: <191974@nixpkgs.nixlore.dev>
References: <191974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191974#issuecomment-1324170183
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I honestly am not able to see how to fulfill that expectation without actually implementing the support and then deleting half of it, so someone in the future with that use case can figure that half out for themselves again.

my bad I had only seen "throw when neither sudo nor doas" and not the fact that it is required to compute the right flag for ssh. You need to choose for ssh support, and without ssh support since nix is lazy the throw will not be evaluated.
