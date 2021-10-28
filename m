From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of GitHub's CODEOWNERS feature (and replace it)
Date: Thu, 28 Oct 2021 21:20:24 +0000
Message-ID: <143441.c954226210@nixpkgs.nixlore.dev>
In-Reply-To: <143441@nixpkgs.nixlore.dev>
References: <143441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143441#issuecomment-954226210
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this just means that some people are using it wrong, not that feature is useless itself.

I think "using it wrong" does not describe it well since for users without write access, there is no way to use it right. This applies to teams as well:

> The other teams are actually no op as well. Only the security team has write access. [[source](https://github.com/NixOS/nixpkgs/pull/124005#issuecomment-846477202)]

So yes, the feature is useless for all teams except the security team.

-----

Generally, I agree that a CODEOWNERS feature is worth-while having, and if those most affected by the spam would like to keep the current solution until a better alternative is set in place, then that's fine for me. By the way, prototyping an alternative implementation is done [here](https://github.com/andir/codeowners-rs).
