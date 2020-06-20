From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: disable flaky test
Date: Sat, 20 Jun 2020 10:24:46 +0000
Message-ID: <91147.c646973638@nixpkgs.nixlore.dev>
In-Reply-To: <91147@nixpkgs.nixlore.dev>
References: <91147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91147#issuecomment-646973638
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for diving into this! What about the other two failures you noticed here: https://github.com/NixOS/nixpkgs/issues/91011#issuecomment-646941788?

Since you already did some analysis, would you mind opening a report upstream as well? That should then be linked in a comment so that in the future people will know if the bug is fixed and the test can be reenabled. Its not a *must* since this PR improves the status quo either way, but it would be a very nice to have.

> Oh jeez that's a lot. Should I switch the target to staging?

Yes, I think that would be better. Especially since there is not that much urgency to it.
