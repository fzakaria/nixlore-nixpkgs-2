From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nsncd: 23.05 regression compared to 22.11
Date: Wed, 01 Mar 2023 10:14:17 +0000
Message-ID: <218813.c1449784650@nixpkgs.nixlore.dev>
In-Reply-To: <218813@nixpkgs.nixlore.dev>
References: <218813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218813#issuecomment-1449784650
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce locally or in a VM test. Sounds like we have a weird interaction with the google NSS module happening here.

@sir4ur0n: Could you dump the nsncd logs around the time you call sudo? If you can, dumping all the journald logs around the time you call sudo could also help. Are you using os-login?

Edit: I suspect this is triggerred by the google OS-login NSS module crashing.
