From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] nixified-ai
Date: Sun, 19 Nov 2023 15:51:38 +0000
Message-ID: <260968.c1817894419@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968#issuecomment-1817894419
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of having these pretty common dependencies in Nixpkgs. Unlike the "stable-diffusion-webui" repo itself, they do not get updated that often, so it shouldn't be too hard to keep them alive either.

One concern I have about this PR and about https://github.com/NixOS/nixpkgs/pull/268015#issuecomment-1817890596 is that most of these packages are not composable: I'm pretty sure we're going to very soon require `catchConflicts = false` because of top-level names such as `models`. As I mention in the other comment, I think we would be better off deviating from the upstream interfaces and using tools like https://github.com/nix-community/nixpkgs-pytools/, but this clearly requires a discussion
