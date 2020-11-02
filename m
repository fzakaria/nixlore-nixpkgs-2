From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add benchmark support in shellFor
Date: Mon, 02 Nov 2020 02:31:26 +0000
Message-ID: <102323.r521300055@nixpkgs.nixlore.dev>
In-Reply-To: <102323@nixpkgs.nixlore.dev>
References: <102323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102323#pullrequestreview-521300055
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've stared at this `shellFor` code a while, and I've come to the conclusion that I don't think the change in this PR is the proper solution.

I think instead what you need to do is enable `doBenchmark` on the packages you want benchmark dependencies for.  In the example in the comment on the `shellFor` function, it would be `p.frontend`, `p.backend`, and `p.common`.

Is there some reason this isn't working?
