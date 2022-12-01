From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 15:35:28 +0000
Message-ID: <201859.c1333949727@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1333949727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still would like to see us to have a better deprecation plan than just breaking all packages in `unstable` right now. Specially considering they seem to be popular packages.

We'd be breaking about 150 packages. How much longer do you want to wait?



> Can we have an issue with a proper timeline marking all maintainers of the broken packages first and give a reasonable time for the maintainers to fix them?

All maintainers were pinged in https://github.com/NixOS/nixpkgs/issues/148779. If people still haven't fixed their packages about a year later there's no reason to wait even longer.
The only people whining here are those who use resholve which, btw, was added to Nixpkgs a year after Python 2's EOL date.

The only thing this PR does is make users take the extra step of accepting insecure packages to install python2 and thereby relieve us of the burden to maintain an EOL piece of software.
While a timeline for the actual removal would be nice, that can be discussed in a follow-up issue. This PR is just a first step and it's honestly overdue.
