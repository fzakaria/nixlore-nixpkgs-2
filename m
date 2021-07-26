From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: conservative undefined variables
Date: Mon, 26 Jul 2021 15:00:10 +0000
Message-ID: <130607.c886778847@nixpkgs.nixlore.dev>
In-Reply-To: <130607@nixpkgs.nixlore.dev>
References: <130607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130607#issuecomment-886778847
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thank you for the review!

I also feel that the phases should all be arrays. It seems like such a big change from the existing as you mentioned, that I'm not sure even where to start.

What should be the process moving forward? 
Should we wait for a couple of PRs to be approved and ask for testing?
Or should we merge first the ones that seem fine and test later?

I don't know what the burden for testing is, I was thinking of testing them individually and merging, but maybe that is not convenient.
