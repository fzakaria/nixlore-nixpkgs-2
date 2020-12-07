From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions discussion
Date: Mon, 07 Dec 2020 07:33:13 +0000
Message-ID: <105783.c739730392@nixpkgs.nixlore.dev>
In-Reply-To: <105783@nixpkgs.nixlore.dev>
References: <105783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105783#issuecomment-739730392
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The only problem with it is that writing and maintaining it is hackier and more work then the Firefox wrapper implementation itself. 

(The real problem being that we do not have Nixpkgs-wide solution that is not as heavy-weight as NixOS tests but is capable enough to write a Firefox test… I am almost sure that my profile generation functions are close to being sufficient to double as tests, and I am also almost sure that they will be rejected due to duplicating functionality or something if I do try to convert them into hacky tests, has happenned last time I tried to submit medium-weight tests for GUI packages)

>Also I am intrigued of your definition of a _hack_, because copying executables and linking configuration into the right places is how NixOS works. 

NixOS is all about symlinks, actually copying an executable is rare. So there is a difference here.

>But also... it's always easy to point fingers from a safe distance and demanding a testing harness .

The underlying question is: for _default_ behaviour of Firefox, is stagnation (without stopping to track upstream releases, of course) better than occasional state-loss changes? «Yes, stagnation is better» and «No, stagnation is worse» both have significant support.
