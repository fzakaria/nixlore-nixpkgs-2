From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Sat, 14 Jan 2023 09:41:24 +0000
Message-ID: <208379.c1382701790@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1382701790
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can simply make Julia packages coming with binary blogs work by using `buildFHSUserEnv`. With it the second argument of `withPackages` looses its raison d'être and the workflow is much streamlined.

I'm closing this PR and I'll open another one based on this approach and a single argument `withPackages`. Thanks to everyone who helped out testing and point out problems.
