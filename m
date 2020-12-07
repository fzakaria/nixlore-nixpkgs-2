From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions discussion
Date: Mon, 07 Dec 2020 11:18:24 +0000
Message-ID: <105783.c739853793@nixpkgs.nixlore.dev>
In-Reply-To: <105783@nixpkgs.nixlore.dev>
References: <105783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105783#issuecomment-739853793
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think automated tests could prevent the issue for this case.

In a sense, what was missed is the very existence of the requirement…

> An option is enforcing two or more approving reviews for non-trivial changes.  For trivial changes, a committer can attach a label and make a bot approves it automatically.  It would increase stale PRs, though.

Maybe restricting the policy to «feature» changes and «popular» packages could slow down the rate of risky changes without burdening the part where getting any reviewers interested is the hard part.
