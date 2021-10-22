From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Fri, 22 Oct 2021 13:33:25 +0000
Message-ID: <141794.c949636686@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#issuecomment-949636686
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This need a mention in the release notes and aliases that explain why the packages have been removed.

This what? Can you be more specific?
This PR is affecting broken packages mostly.
`wxPython` was renamed to `wxPython_3` and `wxPython` became `latest` (as is expected) but all occurrences were accounted and fixed (used ripgrep for this).
Is this what you mean?

I'm not sure it is worth replacing a list of broken packages with aliases saying it is broken. It was already broken. The goal is to do clean-up.
