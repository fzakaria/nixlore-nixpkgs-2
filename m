From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix expose forAllSystems
Date: Mon, 16 Jan 2023 18:27:15 +0000
Message-ID: <208020.c1384422284@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1384422284
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @domenkozar A `forAllSystems` function does not solve their problem, which appears to be a misunderstanding of the schema of the `phps` flake, or a misunderstanding of the schema suggested by the Nix CLI, or a guess informed by some example somewhere that's "unintuitive" and therefore not translatable to the use case at hand. It does illustrate that we have a general problem with system handling, where "plain" flakes are bad examples. The normal thing, to operate with a context that has an implied system, should be easy. No introductory tutorial should have to deal with `system` more than once (or not at all).

It does not, but it proves the point if that was indeed a system attribute not supported by a flake.

I'm happy to hear this is moving further :partying_face: 

Thanks for the hard work!
