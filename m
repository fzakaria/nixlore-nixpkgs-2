From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Fri, 07 Jul 2023 09:49:08 +0000
Message-ID: <242026.c1625154347@nixpkgs.nixlore.dev>
In-Reply-To: <242026@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#issuecomment-1625154347
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>considering this

Considering what?

>and the deprecations in the meantime, I think it is the most time efficient if we continue in the other PR and lift anything missed there from here.

The deprecations and changes are fairly small. The main point of this PR is the alternative api layout, which would be more effort to change.

And my ulterior motive here is obviously to keep the nixos module looking close to the rest of the external module to save time when porting the rest of the it in the future.
