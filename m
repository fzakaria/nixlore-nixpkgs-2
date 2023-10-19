From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 19 Oct 2023 13:09:44 +0000
Message-ID: <258558.c1770958405@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#issuecomment-1770958405
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds First of all, thank you for taking your time to review this PR.

> I'm not the best when it comes to systemd hardening options, so i hold of on that for now, but i wouldn't dismiss the comments by schuelermine without a response. I've commonly seen other modules tag the redundant options with a comment stating where it is also implied.

The problem with the previous comments on the unit hardening by @schuelermine is that none of these are directly actionable for me. In essence they boil down to “is this type of hardening really necessary?” and the answer to all of those is “in my opinion, yes” but opinions may of course differ. Personally I follow the advice by `systemd-analyze security` and harden everything up until where the service stops working.

Regarding adding comments to options that are implied by each other, I don't think that is a good idea. First of all, that is nicely documented in the [systemd manpages](https://www.freedesktop.org/software/systemd/man/) and second, these things might change with the version of systemd and become outdated.
