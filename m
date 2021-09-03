From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Fri, 03 Sep 2021 10:00:32 +0000
Message-ID: <135934.c912417860@nixpkgs.nixlore.dev>
In-Reply-To: <135934@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#issuecomment-912417860
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about having it in our repos and I can definitely promote the idea if somebody wants to make a PR.

I don't do that much of javascript, so I don't know how annoying it would be to have the client library from nix and not from npm, would it make the development workflow much worse?

Or, could se actually promote some changes to the client and cli codebases, that would allow us for example install the binaries and the node api library somewhere, and the js code could find this e.g. through an environment variable?
